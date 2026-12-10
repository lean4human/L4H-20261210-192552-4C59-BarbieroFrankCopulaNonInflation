import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Probability.Moments.Variance

open MeasureTheory Set ProbabilityTheory
open scoped ENNReal BigOperators

private def unit : Set ℝ := Icc 0 1

private noncomputable def uniform : Measure ℝ := volume.restrict unit

private noncomputable def w (x : ℝ) : ℝ := 1 - Real.exp (-x)

private noncomputable def denominator (T u v : ℝ) : ℝ := w T - w (T*u) * w (T*v)

private noncomputable def cdf (T u v : ℝ) : ℝ :=
  if T = 0 then u * v else -Real.log (denominator T u v / w T) / T

private noncomputable def pearson {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (f g : Ω → ℝ) : ℝ :=
  covariance f g μ / (Real.sqrt (variance f μ) * Real.sqrt (variance g μ))

private noncomputable def below {Ω : Type*} (s : Set Ω) : Ω → ℝ := s.indicator 1

private def coordinate (first : Bool) (p : ℝ × ℝ) : ℝ := if first then p.1 else p.2

private def lowerEvent (first : Bool) (x : ℝ) : Set (ℝ × ℝ) := coordinate first ⁻¹' Iic x

private noncomputable def score (s : Finset ℕ) (threshold : ℕ → ℝ) (first : Bool) (p : ℝ × ℝ) : ℝ :=
  (1 + s.card : ℝ) - (∑ j ∈ s, below (lowerEvent first (threshold j))) p

private def isFrank (T : ℝ) (μ : Measure (ℝ × ℝ)) : Prop :=
  μ.map Prod.fst = uniform ∧ μ.map Prod.snd = uniform ∧
    ∀ u ∈ unit, ∀ v ∈ unit, μ (Iic u ×ˢ Iic v) = ENNReal.ofReal (cdf T u v)

/-- Population Pearson correlation cannot increase in magnitude when both coordinates of a
bivariate Frank copula are scored by consecutive, equally spaced integer categories. -/
def claim : Prop :=
  ∀ (T : ℝ) (μ : Measure (ℝ × ℝ)) [IsProbabilityMeasure μ], isFrank T μ →
    ∀ (s t : Finset ℕ) (a b : ℕ → ℝ), s.Nonempty → t.Nonempty →
      StrictMonoOn a (↑s : Set ℕ) → StrictMonoOn b (↑t : Set ℕ) →
      (∀ j ∈ s, a j ∈ Ioo (0 : ℝ) 1) → (∀ j ∈ t, b j ∈ Ioo (0 : ℝ) 1) →
      |pearson μ (score s a true) (score t b false)| ≤
        |pearson μ Prod.fst Prod.snd|

def wishpool_target_prop : Prop := claim

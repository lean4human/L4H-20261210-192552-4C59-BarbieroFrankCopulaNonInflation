# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barbiero’s non-inflation conjecture for ordinal discretization of the Frank copula

## Original statement

    Let $T\in\mathbb R$ and let $(U,V)$ have the bivariate Frank copula law with parameter $T$ and uniform margins on $[0,1]$. Choose any two finite, nonempty, strictly increasing lists of interior thresholds, one for each coordinate. Let $Q(U)$ and $R(V)$ be the corresponding ordinal scores, coded by consecutive integers starting at $1$. Barbiero conjectured that the following holds for every such parameter and pair of lists.
    
    $$\left|\operatorname{Corr}(Q(U),R(V))\right|\le \left|\operatorname{Corr}(U,V)\right|.$$

## Source or original work

    Alessandro Barbiero, The Frank copula as a latent model for ordinal variables: dependence structure, correlation attenuation, and statistical inference. Advances in Data Analysis and Classification (2026). DOI 10.1007/s11634-026-00709-1. Published 26 September 2026. The unnumbered conjecture appears in §2.2, paragraph 17, and is restated in §5, paragraph 1. §2.2 reads, “The numerical evidence presented above strongly suggests that discretization of the Frank copula cannot inflate linear correlation, a property analogous to the extremal property of the Gaussian distribution. At present, however, this remains a conjecture, since a general theoretical proof has not been obtained.” The English statement and its Chinese translation adapt the magnitude bound in the version of record. The excerpt is licensed CC BY 4.0.

## Definitions and assumptions

    For $u,v\in[0,1]$ the joint cumulative distribution function is given by
    
    $$
    C_T(u,v)=
    \begin{cases}
    uv, & T=0,\\[6pt]
    -\dfrac{1}{T}\log\!\left(1-\dfrac{(1-e^{-Tu})(1-e^{-Tv})}{1-e^{-T}}\right), & T\ne 0.
    \end{cases}
    $$
    
    Write the threshold lists as $0<a_1<\cdots<a_m<1$ and $0<b_1<\cdots<b_n<1$, where $m,n\ge 1$ may differ. Define $Q(u)=1+\#\{i\in\{1,\ldots,m\}\mid a_i<u\}$ and $R(v)=1+\#\{j\in\{1,\ldots,n\}\mid b_j<v\}$. Uniform margins make either endpoint convention at a threshold equivalent almost surely. Here $\operatorname{Corr}$ denotes population Pearson correlation. The latent correlation $\operatorname{Corr}(U,V)$ is the copula’s Spearman $\rho_S$.

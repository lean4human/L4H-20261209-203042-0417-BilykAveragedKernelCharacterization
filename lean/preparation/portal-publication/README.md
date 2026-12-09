# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bilyk et al.’s averaged-kernel conjecture for multivariate spherical energy

## Original statement

    For every ambient dimension $d\ge 2$, every arity $n\ge 3$, and every continuous, symmetric, rotationally invariant real kernel $K$ on $(S^{d-1})^n$, does normalized surface measure $\sigma$ globally minimize the energy $I_K$ over all Borel probability measures on $S^{d-1}$ if and only if the averaged two-input kernel $U_K^{\sigma^{n-2}}$ is conditionally positive definite?

## Source or original work

    Bilyk et al. state the conjecture immediately before Theorem 5.3 in §5. Part (i) of that theorem implies conditional positive definiteness when surface measure globally minimizes the multivariate energy. Part (ii) establishes local minimization under the stronger hypothesis that surface measure uniquely minimizes the averaged two-input energy. The paragraph after the theorem explicitly asks about the global converse. [arXiv:2104.03410v1, p. 15](https://arxiv.org/pdf/2104.03410#page=15)

## Definitions and assumptions

    Let $S=S^{d-1}\subset\mathbb R^d$ be the unit sphere and let $\mathcal P(S)$ be its Borel probability measures. Symmetry means invariance under permutations of the inputs. As in equation (5.1), rotational invariance means that $K$ depends only on the Gram matrix $(\langle x_i,x_j\rangle)_{i,j=1}^n$. Equivalently, $K$ is invariant under simultaneous orthogonal transformations of all inputs.
    
    For $\mu\in\mathcal P(S)$, define the energy and the averaged kernel by
    $$
    I_K(\mu)=\int_{S^n} K(x_1,\ldots,x_n)\,d\mu^{\otimes n}(x_1,\ldots,x_n),
    \qquad
    U_K^{\sigma^{n-2}}(x,y)=
    \int_{S^{n-2}} K(z_1,\ldots,z_{n-2},x,y)\,d\sigma^{\otimes(n-2)}(z_1,\ldots,z_{n-2}).
    $$
    Global minimization by $\sigma$ means $I_K(\sigma)\le I_K(\mu)$ for every $\mu\in\mathcal P(S)$. Conditional positive definiteness of the symmetric pair kernel $U=U_K^{\sigma^{n-2}}$ means
    $$
    \int_S\int_S U(x,y)\,d\nu(y)\,d\nu(x)\ge 0
    \qquad
    \text{for every finite signed Borel measure }\nu\text{ on }S\text{ with }\nu(S)=0.
    $$
    For this rotationally invariant pair kernel, §5, p. 14 identifies conditional positive definiteness with global minimization of $I_U$ by $\sigma$.
    
    The Lean target writes $n=m+3$ and expresses the signed-measure test using differences of two finite positive measures of equal total mass.

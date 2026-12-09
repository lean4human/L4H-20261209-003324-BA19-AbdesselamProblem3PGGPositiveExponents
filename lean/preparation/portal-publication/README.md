# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abdesselam’s Problem 3 on the Padded General Ginibre Inequalities at Arbitrary Positive Exponents

## Original statement

    Do the padded general Ginibre (PGG) inequalities in Theorem 2.3 continue to hold at every positive real exponent? Specifically, does
    
    $$
    \sum_{\alpha+\beta=\mathbf{1}_m}
    \mathbf{1}_{\{\rho(\alpha V)=0\}}\,\varepsilon^\beta\,
    P(u+\alpha V)^{-\eta}\,P(u+\beta V)^{-\eta}\ \geq\ 0
    $$
    
    hold for every $\eta>0$ and every choice of data satisfying the assumptions below?

## Source or original work

    Abdelmalek Abdesselam, Non-Abelian correlation inequalities and stable determinantal polynomials, arXiv:2207.07603v2, 2 August 2022. Section 4, Problem 3, first question, printed p. 14, asks whether Theorem 2.3 (pp. 9–10) extends from positive half-integer exponents to arbitrary positive real exponents.

## Definitions and assumptions

    Let $n$ be the number of matrices and $q$ a positive integer. Let $A_1,\ldots,A_n$ be real symmetric positive semidefinite $q\times q$ matrices whose sum is positive definite. Define $P(x)=\det(\sum_{j=1}^n x_j A_j)$.
    
    Let $L\geq 0$ be an integer and $\rho:\mathbb{Z}^n\to(\mathbb{Z}/2\mathbb{Z})^L$ an additive homomorphism. A natural multi-index $a$ is even when $\rho(a)=0$.
    
    Choose an integer $m\geq 0$, a matrix $V\in\mathbb{N}^{m\times n}$, signs $\varepsilon_i\in\{-1,1\}$ for $1\leq i\leq m$, and a padding vector $u\in\mathbb{N}_{>0}^n$. Require $\rho(\mathbf{1}_m V)=0$ and $\rho(u)=0$, where $\mathbf{1}_m$ is the all-ones row vector. The sum runs over $\alpha,\beta\in\mathbb{N}^m$ with $\alpha+\beta=\mathbf{1}_m$, and $\varepsilon^\beta=\prod_{i=1}^m\varepsilon_i^{\beta_i}$. Products such as $\alpha V$ are row-vector–matrix products. All determinant powers are real powers at the positive padded arguments.

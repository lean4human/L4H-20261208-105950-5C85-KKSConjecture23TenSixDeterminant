# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan–Krattenthaler–Schlosser Conjecture 23 on the product evaluation of G₁,₃,₆,₀

## Original statement

    For an integer $n\ge 1$, define the determinant
    $$
    G_{1,3,6,0}(n)=\det_{0\le i,j\le n-1}\left(2^{i+3}\binom{i+4j+6}{4j+1}+\binom{-i+4j}{4j+1}\right).
    $$
    
    For $p\ge 0$, use $\binom{x}{p}=\frac{\prod_{r=0}^{p-1}(x-r)}{p!}$, with the empty product equal to $1$. This convention applies even when the upper argument $x$ is negative. Let $\Gamma$ denote the Gamma function.
    
    Does the following equality hold for every such $n$?
    $$
    G_{1,3,6,0}(n)=\prod_{i=1}^{n}\frac{8(2i-1)(2i+1)^2(4i-1)(4i+1)\,\Gamma(6i+2)\,\Gamma(\frac{i+2}{4})}{(i+1)(i+2)(i+3)(i+4)\,\Gamma(5i+2)\,\Gamma(\frac{5i+6}{4})}.
    $$

## Source or original work

    Christoph Koutschan, Christian Krattenthaler and Michael J. Schlosser, Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations, arXiv:2401.08481v1 (16 January 2024). Section 10, Conjecture 23, equation (10.6), printed p. 33 (PDF page 33). The determinant family is defined on p. 32, and equation (1.2) on p. 1 gives the binomial convention.

## Definitions and assumptions

    The matrix size $n$ is an integer with $n\ge 1$. The row and column indices run from $0$ to $n-1$.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mane’s Conjecture 6.4 on the factorization of negative-index k-generalized Fibonacci polynomials

## Original statement

    Prove that for every pair of integers $k\ge 2$ and $2\le s\le k+1$, the following polynomial identity holds in $\mathbb Z[x]$.
    $$
    \mathcal F_{-sk,k}(x)=-x(x^k+1)^{s-2}(x^k+s).
    $$

## Source or original work

    S. R. Mane, “Identically vanishing k-generalized Fibonacci polynomials,” arXiv:2507.11596v4 (24 February 2026), §6, Conjecture 6.4, equation (6.4), printed p. 19.

## Definitions and assumptions

    For each integer $k\ge 2$, take $x$ to be an indeterminate and define the $k$-generalized Fibonacci polynomials with initial values
    $$
    \mathcal F_{1,k}(x)=1,\qquad \mathcal F_{n,k}(x)=0\quad (-(k-2)\le n\le 0).
    $$
    For $n\le 1-k$, extend them to lower indices by the recurrence
    $$
    \mathcal F_{n,k}(x)=\mathcal F_{n+k,k}(x)-\sum_{j=1}^{k-1} x^j\,\mathcal F_{n+j,k}(x).
    $$

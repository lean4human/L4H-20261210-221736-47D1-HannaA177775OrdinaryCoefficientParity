# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for the ordinary coefficients of OEIS A177775

## Original statement

    Let $a(n)=[X^n]G$ be the ordinary coefficients of the integer power series $G$ defined below. Prove that for every natural number $n\ge 1$,
    $$
    \operatorname{Odd}(a(n)) \iff \exists k\in\mathbb{N},\quad n=2^k.
    $$

## Source or original work

    Paul D. Hanna, OEIS A177775, conjecture comment dated May 19, 2026, in revision 10 of May 20, 2026.

## Definitions and assumptions

    Let $G\in\mathbb{Z}[[X]]$ have $[X^0]G=0$ and $[X]G=[X^2]G=1$. Define its compositional iterates by
    $$
    G^{[0]}(X)=X,\qquad G^{[m+1]}(X)=G^{[m]}(G(X))\quad(m\in\mathbb{N}).
    $$
    Require that for every natural number $n>2$,
    $$
    [X^n]G^{[n]}=[X^n]G^{[n-1]}.
    $$
    These conditions determine a unique integer power series.

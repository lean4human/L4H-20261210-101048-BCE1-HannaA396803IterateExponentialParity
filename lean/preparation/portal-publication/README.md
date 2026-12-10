# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for OEIS A396803

## Original statement

    Let $a(n)$ be the terms of OEIS A396803. Their exponential generating function $A(x)$ satisfies
    $$
    A(x)=\sum_{n\ge 1}a(n)\frac{x^n}{n!}
        =x\,\exp\!\left(A(A(A(x)))\right).
    $$
    
    Hanna conjectured that every integer $n\ge 1$ satisfies
    $$
    a(n)\text{ is odd}\quad\Longleftrightarrow\quad n\text{ is odd}.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A396803 (entry dated June 8, 2026). The parity conjecture is the first item under COMMENTS, and the defining equation is FORMULA (1.b).

## Definitions and assumptions

    The equation is in $\mathbb{Q}[[x]]$, with $A(0)=0$ and the formal exponential. The Lean target represents each $a(n)$ by a natural number whose rational cast equals $n!\,[x^n]A(x)$ for $n\ge 1$.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and McKay’s conjecture on counting Latin rectangles

## Original statement

    For $n\ge 1$ and $k\ge 0$, let $L(k,n)$ count the labelled $k\times n$ matrices on the alphabet $\{1,\ldots,n\}$ with no repeated symbol in any row or column. Row, column and symbol labels are fixed. In particular, $L(0,n)=1$.
    
    Write $[n;k]=\prod_{j=0}^{k-1}(n-j)$ for the falling factorial, with $[n;0]=1$.
    
    Godsil and McKay conjectured that for every fixed real $\delta>0$ and every sequence $k\colon\mathbb{N}\to\mathbb{N}$ with $k(n)=O(n^{1-\delta})$, the following asymptotic holds.
    
    $$
    L(k(n),n)\sim (n!)^{k(n)}
    \left(\frac{[n;k(n)]}{n^{k(n)}}\right)^{n}
    \left(1-\frac{k(n)}{n}\right)^{-n/2}
    \exp\left(-\frac{k(n)}{2}\right)
    \qquad (n\to\infty).
    $$

## Source or original work

    C. D. Godsil and Brendan D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48(1) (1990), pp. 19–44. DOI 10.1016/0095-8956(90)90128-M. Printed p. 20, equation (3) and the conjecture in the paragraph immediately after Theorem 1.1.

## Definitions and assumptions

    The growth bound means that some $C>0$ satisfies $k(n)\le C n^{1-\delta}$ for all sufficiently large positive integers $n$. It implies $k(n)<n$ eventually, so the comparison expression is positive on that tail. The symbol $\sim$ means that the quotient of the left-hand side by the right-hand side tends to $1$.

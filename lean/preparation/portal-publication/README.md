# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Howroyd’s OEIS A391632 conjecture on Andrásfai mutual-visibility sets

## Original statement

    For each integer $n\ge 1$, let $G_n$ be the Andrásfai graph on the labelled vertex set $\mathbb{Z}/(3n-1)\mathbb{Z}$. Distinct vertices $u,v$ are adjacent if the representative of $v-u$ in $\{0,\ldots,3n-2\}$ lies in $\{1,4,\ldots,3n-2\}$. A subset $S$ of the vertices is mutual-visible if, for every pair of distinct vertices $u,v\in S$, there exists a shortest $u$–$v$ path in $G_n$ whose internal vertices lie outside $S$. Let $a(n)$ be the number of all such labelled subsets, including the empty set and singletons.
    
    The conjectured ordinary generating function is
    $$\sum_{n\ge 1} a(n)x^n=\frac{x(4-19x+33x^2-40x^3+8x^4)}{1-10x+29x^2-32x^3+8x^4}.$$

## Source or original work

    Andrew Howroyd, generating-function conjecture in OEIS A391632, “Number of mutual-visibility sets in the n-Andrásfai graph”, 12 January 2026. The citation is retained in revision #35 (30 October 2026).

## Definitions and assumptions

    All subsets are counted individually with their vertex labels. Shortest paths are measured in the host graph $G_n$. The series belongs to $\mathbb{Q}[[x]]$ and starts at degree one. The denominator has constant coefficient one, so its formal inverse exists.

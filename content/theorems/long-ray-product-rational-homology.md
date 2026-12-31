---
name: Projection off the long ray preserves rational homology
kind: general
concerns: {properties: [rationally-acyclic, contractible]}
status: lean
lean: TopologyByExample.LongRayProjection.rational
---
## Statement

Let $L$ denote the [long ray](../spaces/long-ray/index.md).
For every space $X$ and every $n\ge0$, the projection $X\times L\to X$
induces an isomorphism on [singular homology](../glossary/singular-homology.md)
$$
H_n(X\times L;\mathbb Q)\longrightarrow H_n(X;\mathbb Q).
$$

## Proof

Use the bounded initial interval argument for
[integral homology](long-ray-product-integral-homology.md).
It works verbatim for a cycle with rational coefficients, since its support
is still contained in the product of $X$ with a compact initial interval
of the ray. $\blacksquare$

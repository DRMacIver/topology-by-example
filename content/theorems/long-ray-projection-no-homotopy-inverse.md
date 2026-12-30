---
name: Projection off the long ray has no homotopy left inverse
kind: general
concerns: {properties: [contractible, weakly-contractible]}
status: lean
lean: TopologyByExample.LongRayProjection.no_left
---
## Statement

Let $X$ be nonempty and $L$ the [long ray](../spaces/long-ray/index.md).
For the first projection $\pi:X\times L\to X$, no continuous
$g:X\to X\times L$ satisfies $g\pi\simeq\mathrm{id}_{X\times L}$.

## Proof

Fix $x\in X$. Restricting such a homotopy to $\{x\}\times L$
and projecting to the second coordinate gives a homotopy of the
identity of $L$ to the constant map at the second coordinate of $g(x)$.
This contradicts [noncontractibility of the long ray](../spaces/long-ray/contractible.md). $\blacksquare$

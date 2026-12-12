---
name: Coherence of an Alexandroff duplicate implies coherence of the space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.coherent, arg1.coherent]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.reflectCoherentSpace
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[coherent](../properties/coherent.md), then $X$ is coherent.

## Proof

Let $K,L$ be compact saturated subsets of $X$. Their preimages under the
projection $p$ are [compact](alexandroff-duplicate-compact.md) and saturated,
since preimages preserve intersections of open sets. By coherence of
$D(X)$ the intersection $p^{-1}(K)\cap p^{-1}(L)$ is compact. Its continuous
image under $p$ is $K\cap L$. $\blacksquare$

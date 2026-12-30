---
name: Hemicompactness of marked sums with compact rows
kind: general
concerns: {properties: [hemicompact, nowhere-locally-compact]}
status: lean
lean: TopologyByExample.SectionSum.hemicompact
---
## Statement

When $K$ is compact and $p$ free, [the marked sum](section-sum-density.md)
$X(p,a)$ is [hemicompact](../properties/hemicompact.md) and
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

The first $n+1$ rows form a compact set. Every compact subset lies
in one such set by [finite row support](section-sum-compact.md).
Each nonempty open set meets infinitely many rows because $p$ is
free, so all compact sets have empty interior. $\blacksquare$

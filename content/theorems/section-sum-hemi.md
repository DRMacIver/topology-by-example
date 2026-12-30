---
name: 'Marked sums of a compact space along a free ultrafilter are hemicompact and nowhere locally compact'
kind: general
concerns: {properties: [hemicompact, nowhere-locally-compact]}
status: lean
lean: TopologyByExample.SectionSum.compact_rows
---
## Statement

Let $p$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on
$\mathbb N$ and let $X(p,a)$ be a [marked sum](section-sum-density.md) of
copies of a [compact](../properties/compact.md) space. Then $X(p,a)$ is
[hemicompact](../properties/hemicompact.md) and
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

The first $n+1$ rows form a compact set. Every compact subset lies
in one such set by [finite row support](section-sum-compact.md).
Each nonempty open set meets infinitely many rows because $p$ is
free, so all compact sets have empty interior. $\blacksquare$

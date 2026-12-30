---
name: 'A nonconstant self-map is continuous exactly when it is continuous on the ordinary sum and fixes the marks of an ultrafilter set of rows'
status: lean
lean: TopologyByExample.SectionSum.CantorRows.self_maps
order: 1
---
## Statement

Let $p$ be the ultrafilter and $m_n$ the marks in the
[definition of the space](../index.md). A map $f$ from the space to itself is
continuous if and only if it is constant or both of the following conditions
hold.

1. The map $f$ is continuous for the ordinary sum topology on
   $\mathbb N\times C$.
2. $\{n:f(m_n)=m_n\}\in p$.

## Proof

The ordinary sum of Cantor spaces is locally compact and Hausdorff,
hence compactly generated. Apply the
[self-map theorem for marked sums](../../../theorems/section-sum-fixed.md). $\blacksquare$

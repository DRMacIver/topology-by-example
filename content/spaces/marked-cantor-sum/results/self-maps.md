---
name: The continuous self-maps
status: lean
lean: TopologyByExample.SectionSum.self_iff
order: 1
---
## Statement

A self-map $f$ is continuous exactly when it is constant or both of the
following conditions hold.

1. In the usual sum topology $f$ is continuous.
2. $\{n:f(m_n)=m_n\}\in p$.

## Proof

The ordinary sum of Cantor spaces is locally compact and Hausdorff,
hence compactly generated. Apply the
[self-map theorem for marked sums](../../../theorems/section-sum-fixed.md). $\blacksquare$

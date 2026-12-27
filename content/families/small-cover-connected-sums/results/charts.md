---
name: Charts of dimension $4(r+9)$
status: lean
lean: TopologyByExample.BlowUp.CoverExample.chart
order: 1
---
## Statement

Every point of $C_r$ has a neighbourhood homeomorphic to an
open subset of $\mathbb R^{4(r+9)}$.

## Proof

The small cover is a
[four-manifold](../../../spaces/rationally-acyclic-small-cover/topological-manifold.md),
so products of charts give charts of dimension $4k$ on $U^k$.
On the [pair manifold](../../manifold-products/values/homogeneous.md)
the chart dimension is the number $d+3$ of labels minus three,
again $4k$. The open cover by the two
[punctured summands](../../../theorems/connected-sum-split-homology.md)
therefore supplies charts of this dimension throughout $C_r$.
$\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.SuslinLine.cardinality_continuum
lean_proof: by exact TopologyByExample.SuslinLine.cardinality_continuum required_pos_binary_2d_souslin_2d_tree
---
## Proof

The space $S$ is [first countable](results/first-countable.md), Hausdorff (since it is [linearly orderable](linearly-orderable.md) and [linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md)), and Lindelöf (since it is [σ-compact](sigma-compact.md) and [σ-compact spaces are Lindelöf](../../theorems/sigma-compact-implies-lindelof.md)). Hence $|S| \le \mathfrak{c}$ because [first-countable Lindelöf Hausdorff spaces have size at most continuum](../../theorems/first-countable-lindelof-cardinality.md).

For the reverse inequality, suppose $|S| < \mathfrak{c}$. Since $S$ is [connected](connected.md), [connected spaces of cardinality less than the continuum are strongly connected](../../theorems/connected-less-than-continuum-implies-strongly-connected.md). Because $S$ is [perfectly normal](perfectly-normal.md) and Hausdorff, Urysohn's lemma makes it functionally Hausdorff, so [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). This contradicts that $S$ is a nonempty dense linear order without endpoints and therefore has more than one point. Thus $|S| = \mathfrak{c}$. $\blacksquare$

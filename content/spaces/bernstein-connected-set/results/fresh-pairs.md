---
name: Fresh pairs at every stage
status: lean
lean: TopologyByExample.BernsteinPlane.pairs_source_spec
---
## Statement

For each $\alpha<\mathfrak c$, the two chosen points $a_\alpha,b_\alpha$
are distinct members of $C_\alpha$, and neither equals $a_\beta$ or
$b_\beta$ for any $\beta<\alpha$.

## Proof

At stage $\alpha$, the union of both earlier ranges has cardinality less
than $\mathfrak c$. The [intersection $C_\alpha\cap D$ has cardinality
$\mathfrak c$](../../../theorems/meagre-plane-continuum-intersections.md).
Choose $a_\alpha$ outside those ranges, then choose $b_\alpha$ avoiding
the same ranges and $a_\alpha$. Both belong to $C_\alpha$ and satisfy
the stated exclusions. $\blacksquare$

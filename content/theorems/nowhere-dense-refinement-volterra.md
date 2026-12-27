---
name: 'The α-topology reflects the Volterra property'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~result.volterra, arg1.volterra]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.volterra
---
## Statement

If the [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of $X$ is [Volterra](../properties/volterra.md), then $X$ is Volterra.

## Proof

Every original $G_\delta$ set is still a $G_\delta$ set after refinement,
and [density](nowhere-dense-refinement-dense.md) is unchanged. Thus
two dense $G_\delta$ sets in $X$ have dense intersection in the refinement,
hence in $X$. $\blacksquare$

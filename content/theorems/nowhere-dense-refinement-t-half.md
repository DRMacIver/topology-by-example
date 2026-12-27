---
name: 'Locally closed points become open or closed in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.t-d, result.t-half]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.tHalf
lean_proof: fun _ ↦ TopologyByExample.NowhereDenseRefinement.tHalf
---
## Statement

If $X$ is [$T_D$](../properties/t-d.md), its
[nowhere dense refinement](../operators/nowhere-dense-refinement.md)
is [$T_{1/2}$](../properties/t-half.md).

## Proof

An open singleton stays open. For any other point $x$ choose an open $U$
with $U\cap\overline{\{x\}}=\{x\}$. If the closure had nonempty
interior, this interior would contain $x$, since every open set meeting
$\overline{\{x\}}$ contains $x$. Intersecting it with $U$ would make
$\{x\}$ open. Thus $\{x\}$ is nowhere dense and becomes closed in the
refinement. $\blacksquare$

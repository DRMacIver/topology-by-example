---
name: 'Semiregularity in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~result.semiregular, arg1.semiregular]
  - [~result.semiregular, arg1.nodec]
  - [~arg1.semiregular, ~arg1.nodec, result.semiregular]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.semiregular_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.NowhereDenseRefinement.semiregular_iff.mp h).1,
  fun h ↦ (TopologyByExample.NowhereDenseRefinement.semiregular_iff.mp h).2,
  fun h k ↦ TopologyByExample.NowhereDenseRefinement.semiregular_iff.mpr ⟨h, k⟩⟩
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [semiregular](../properties/semiregular.md) if and only if
$X$ is semiregular and [nodec](../properties/nodec.md).

## Proof

The [regular open sets](nowhere-dense-refinement-regular-open.md)
are unchanged. If they form a base in the refinement, each refined
open set must therefore be open in $X$. The two topologies coincide,
so $X$ is semiregular and [nodec](nowhere-dense-refinement-nodec.md).

Conversely, in a nodec space each nowhere dense set is closed.
Deleting it from an open set gives another open set. The refinement
therefore leaves the topology and its semiregularity unchanged. $\blacksquare$

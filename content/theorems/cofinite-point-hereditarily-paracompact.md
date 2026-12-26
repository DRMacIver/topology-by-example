---
name: Hereditary paracompactness passes to the cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.hereditarily-paracompact, result.hereditarily-paracompact]
status: lean
lean: TopologyByExample.CofinitePoint.hereditarilyParacompact_iff
lean_proof: "fun _ ↦ TopologyByExample.CofinitePoint.hereditarilyParacompact_iff.mpr ‹_›"
---
## Statement

If $X$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md),
so is its [cofinite-point extension](../operators/cofinite-point.md).
The [converse](cofinite-point-hereditarily-paracompact-reflection.md) holds as well.

## Proof

Any subspace containing the extra point is compact. Indeed, one member
of an open cover containing that point leaves only finitely many points
to cover. A finite subcover is locally finite. Every other subspace is
a subspace of $X$ and so is paracompact by hypothesis. $\blacksquare$

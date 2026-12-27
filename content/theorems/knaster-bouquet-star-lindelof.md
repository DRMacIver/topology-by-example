---
name: 'Star-Lindelöf Knaster–Kuratowski bouquets'
kind: transfer
operator: knaster-bouquet
clauses:
  - [~result.star-lindelof, arg1.countable]
  - [~arg1.countable, result.star-lindelof]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.star_iff
lean_proof: >-
  ⟨(TopologyByExample.KnasterDowkerBouquet.star_iff X).mp,
    (TopologyByExample.KnasterDowkerBouquet.star_iff X).mpr⟩
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
over $X$ is [star-Lindelöf](../properties/star-lindelof.md) if and
only if $X$ is [countable](../properties/countable.md).

## Proof

The [star-Lindelöf degree](knaster-bouquet-star-cardinals.md)
is $\aleph_0$ exactly for a countable index space. $\blacksquare$

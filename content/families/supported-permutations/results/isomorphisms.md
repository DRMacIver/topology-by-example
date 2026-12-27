---
name: 'Automatic continuity of isomorphisms'
order: 5
status: lean
lean: TopologyByExample.PointwisePerm.Data.isomorphism
references:
  - source: banakh-guran-protasov-permutation-topologies
    locator: 'Corollary 5.5, arXiv p. 7'
    note: The cited result treats isomorphisms to the finitary group on the same set.
---
## Statement

Every abstract group isomorphism between two members of this family
is a homeomorphism and carries the finitary subgroup onto the
finitary subgroup.

## Proof

Transporting either topology across the isomorphism gives a
Hausdorff group topology on the other group. The [minimum
property](minimum.md) applied in both directions gives continuity
of the isomorphism and its inverse. Centralizers correspond under
an isomorphism, so the [criterion for openness](centralizers.md)
identifies the finitary elements in both groups. $\blacksquare$

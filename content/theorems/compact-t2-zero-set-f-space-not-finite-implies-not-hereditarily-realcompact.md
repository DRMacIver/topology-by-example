---
name: 'Novák’s obstruction to hereditary realcompactness'
kind: implication
hypotheses: [compact, t2, zero-set-f-space, ~finite]
conclusion: ~hereditarily-realcompact
status: lean
lean: TopologyByExample.ZeroSetFSpace.not_hereditarilyRealcompact
cross_ids:
  pi-base: [T000944]
---
## Statement

No infinite compact Hausdorff [F-space in the zero-set sense](../properties/zero-set-f-space.md) is hereditarily realcompact.

## Proof

Disjoint cozero sets have disjoint closures, since their separating
zero sets are closed. Thus the space [contains a copy](f-space-compact-t2-infinite-implies-contains-beta-nat.md) of
$\beta\mathbb N$, hence a copy of Novák’s countably compact noncompact
subspace. This subspace cannot be realcompact, since every countably
compact realcompact space is compact.
$\blacksquare$

---
name: Finite generation in semilocally simply connected Toronto spaces
kind: implication
hypotheses: [toronto, semilocally-simply-connected]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.TorontoSpace.fg_of_semiSimple
---
## Statement

Every [semilocally simply connected](../properties/semilocally-simply-connected.md)
[Toronto space](../properties/toronto.md) has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

A finite space has only finitely many open sets, which
[suffices for finite generation](finitely-many-open-sets-implies-finitely-generated-fundamental-group.md).
For an infinite space, either all paths are constant or the space is
[path connected](infinite-toronto-not-totally-path-disconnected-implies-path-connected.md).
In the latter case it is
[simply connected](infinite-toronto-semilocal-criterion.md).
In both cases every fundamental group is trivial, hence finitely
generated. $\blacksquare$

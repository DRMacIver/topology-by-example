---
name: 'Hereditarily paracompact $k_3$-spaces are sober'
kind: implication
hypotheses: [hereditarily-paracompact, k3-space]
conclusion: sober
status: lean
lean: TopologyByExample.CompactTests.KThree.sober_of_hereditarilyParacompact
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$k_3$-space](../properties/k3-space.md) is [sober](../properties/sober.md).

## Proof

An irreducible closed set is hyperconnected and inherits hereditary
paracompactness. It is therefore
[Noetherian](hereditarily-paracompact-hyperconnected-implies-noetherian.md)
and hence [finite](k3-space-noetherian-subspaces.md).
Since the space is [$T_1$](k3-space-implies-t1.md), a finite
subspace is discrete. A nonempty hyperconnected discrete space is a
singleton, whose sole point is its unique generic point. $\blacksquare$

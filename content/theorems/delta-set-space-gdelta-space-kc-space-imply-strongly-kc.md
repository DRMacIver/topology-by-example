---
name: 'Strong KC from KC in $\Delta$-spaces with $G_\delta$ closed sets'
kind: implication
hypotheses: [delta-set-space, gdelta-space, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.DeltaSetSpace.stronglyKC_of_gdelta
---
## Statement

A [KC](../properties/kc-space.md) space that is both a
[$\Delta$-space](../properties/delta-set-space.md) and a
[$G_\delta$ space](../properties/gdelta-space.md) is
[strongly KC](../properties/strongly-kc.md).

## Proof

Every countably compact subspace is
[again a $\Delta$-space](delta-set-space-continuous-injections.md).
Its closed sets are traces of closed sets, so they are $G_\delta$.
Thus the subspace is
[countable](countably-compact-delta-set-space-gdelta-space-imply-countable.md).
Every open cover of it has a countable subcover and hence a finite
subcover. Being compact, the subspace is closed by the KC property.
$\blacksquare$

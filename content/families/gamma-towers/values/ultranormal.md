---
property: ultranormal
value: true
status: lean
lean: TopologyByExample.GammaTowers.Chain.clopen_separation
lean_proof: 'TopologyByExample.GammaTowers.Chain.clopen_separation C'
---
Given disjoint closed sets $F,H$, one of them, say $F$,
meets the ordinal remainder in a bounded set. Otherwise a
strictly increasing sequence alternating between their ordinal
parts would have a countable supremum in both sets.

Choose a [compact clopen lift](../results/lifts.md) $K$ of
an initial segment containing all ordinals in $F$. Cover
$F\cap K$ by finitely many [clopen sets](zero-dimensional.md)
missing $H$. Adjoin $F\setminus K$ to their union. This
added set is closed and consists of isolated points, so the
result is clopen, contains $F$ and misses $H$. $\blacksquare$

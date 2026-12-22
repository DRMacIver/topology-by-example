---
name: Two ultraconnected upper summands bound covering dimension
kind: general
concerns: {properties: [ultraconnected, dim-at-most-one]}
status: lean
lean: TopologyByExample.ArtinianEnds.End.split_dimension
---
## Statement

Form the [ordinal sum](artinian-ordinal-sum-properties.md) $Z+(T\sqcup S)$
with $T$ and $S$ nonempty, using the description by open sets for
arbitrary spaces. If $T$ and $S$ are [ultraconnected](../properties/ultraconnected.md),
the sum has [dimension at most one](../properties/dim-at-most-one.md).

## Proof

In a finite open cover of $T$ one member contains $T$, since otherwise
its complements would be a finite family of nonempty closed sets with
empty intersection. The same holds for $S$. Applying this to the two
restrictions of a finite open cover of the sum picks out at most two
members. Each contains $Z$, so they already form a cover. Shrink all
other members to the empty set. $\blacksquare$

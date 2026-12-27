---
name: "Outer bases of compact sets"
kind: general
concerns: {properties: [point-countable-base, countable-type]}
status: lean
lean: TopologyByExample.HasPointCountableBase.countableCharacter
---
## Statement

In a space with a [point-countable base](../properties/point-countable-base.md),
each [compact](../properties/compact.md) subset $K$ has countable character.
That is, a countable family of open neighbourhoods of $K$ suffices to refine
every open neighbourhood of $K$.

## Proof

Collect the [indispensable members](point-countable-indispensable-members.md)
of all finite basic covers of $K$. This gives a countable family, by
taking the union over all finite bounds on the size of the cover.
Every open neighbourhood of $K$ contains a finite basic cover by
compactness. Discard redundant members until each remaining member is
indispensable. The union is still a neighbourhood of $K$ contained in
the original one. Only countably many such finite unions are possible. $\blacksquare$

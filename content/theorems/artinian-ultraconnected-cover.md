---
name: Covering an Artinian space by ultraconnected open sets
kind: general
concerns: {properties: [artinian, ultraconnected]}
status: lean
lean: TopologyByExample.ArtinianSpace.irredundant_cover
---
## Statement

Every [Artinian space](../properties/artinian.md) has a finite open cover
by nonempty [ultraconnected](../properties/ultraconnected.md) subspaces,
no one of which contains another.

## Proof

Every open subset is a finite union of such pieces. Otherwise choose
a minimal counterexample $A$. The empty set is an empty union, and
an ultraconnected nonempty open set itself suffices. Thus two points
$x,y$ of $A$ have disjoint closures in $A$.

The complements in $A$ of these two closures are proper open subsets
of $A$. Each is open in the whole space, so by minimality each is a
finite union of the required kind. They cover $A$, a contradiction.

Apply this to the whole space and keep only the inclusion-maximal
members of the resulting finite cover. $\blacksquare$

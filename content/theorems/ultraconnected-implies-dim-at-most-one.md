---
name: Ultraconnected spaces have dimension at most one
kind: implication
hypotheses: [ultraconnected]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_of_ultraconnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space has [covering dimension](../properties/dim-at-most-one.md) at most one. In fact, $\dim X\le 0$.

## Proof

In an ultraconnected space any two nonempty closed sets meet. By induction every nonempty finite family of nonempty closed sets has nonempty intersection. Hence a finite open cover of a nonempty space of this kind has a member equal to the whole space. Keep that member and replace all others by the empty set. This gives a shrinking of multiplicity one. For the empty space the bound is automatic. $\blacksquare$

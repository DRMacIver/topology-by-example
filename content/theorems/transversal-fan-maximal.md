---
name: 'Maximal families of partial transversals'
kind: general
status: lean
lean: TopologyByExample.TransversalFans.saturated_exists
---
## Statement

Fix a level $n$ and any predicate on sets of branches,
calling sets satisfying it small. There exists a family of
[partial transversals](../families/transversal-fans/index.md)
at level $n$ in which distinct members have small intersection
and which contains every partial transversal having small
intersection with all members.

## Proof

Order the families satisfying the pairwise intersection
condition by inclusion. The union of a chain still satisfies
it since any two members occur together at some stage. Take
a maximal family by Zorn's lemma. Any partial transversal
meeting each member in a small set can be adjoined, so already
belongs to the family. $\blacksquare$

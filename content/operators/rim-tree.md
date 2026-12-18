---
name: Rim tree
arity: 1
lean: TopologyByExample.RimTree.Tree {arg1}
notation: 'R({arg1})'
phrase: the rim tree over {arg1}
---
## Definition

Let $Z$ be the [punctured Knaster–Kuratowski fan](../spaces/punctured-knaster-kuratowski-fan/index.md)
and let $E$ be its rim, the set of points of height zero.
In the [ultrafilter bridge tree](biconnected-bridge-tree.md) over the
disjoint union $X\sqcup Z$, retain the entire initial space and the
apexes. Retain all descendants of the apexes and of points of $X\sqcup E$.
Discard all descendants of points of $Z\setminus E$. Give the result
the subspace topology.

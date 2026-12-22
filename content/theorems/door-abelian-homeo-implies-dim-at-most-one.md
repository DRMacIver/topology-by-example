---
name: 'Door spaces with an abelian homeomorphism group have dimension at most one'
kind: implication
hypotheses: [door, abelian-homeomorphism-group]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.DoorSpace.dimAtMostOneSpace_of_abelian
---
## Statement

A [door space](../properties/door.md) with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Let $X$ be such a space. In a door space the points that are not isolated have closed singletons, so they are all of the
same kind, and there are [at most two of them](door-abelian-homeo-kinds.md). Let $S$ be the set of these points and let
$U_1, \ldots, U_m$ be a finite open cover of $X$. For each $x \in X$ choose $i(x)$ with $x \in U_{i(x)}$. Put
$J = \{i(s) : s \in S\}$, which has at most two elements, and $W = \bigcup_{j \in J} U_j$. Every point outside $W$ is
isolated.

Let $V_j = U_j$ for $j \in J$, and $V_j = \{x \in X \setminus W : i(x) = j\}$ for $j \notin J$. These sets are open, $V_j \subseteq
U_j$, and they cover $X$: if $x \notin W$, then $i(x) \notin J$ and $x \in V_{i(x)}$. A point of $W$ lies in $V_j$ only for
$j \in J$, and a point outside $W$ lies only in $V_{i(x)}$. So each point lies in at most two of the sets. $\blacksquare$

---
name: Connected
aliases: []
cross_ids:
  steen-seebach: connected
  pi-base: P000036
  mathlib: PreconnectedSpace
lean: PreconnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.preconnectedSpace_iff
references:
  - {source: willard, locator: "26.1", note: "definition"}
  - {source: engelking, locator: "Section 6.1, p. 352", note: "defines connectedness by decompositions into two nonempty subspaces, and notes that the empty space is connected"}
forms:
  adjective: connected
  predicate: is connected
  negation: is not connected
  plural: are connected
  plural_negation: are not connected
---
## Definition

A space $X$ is **connected** if it is not the union of two disjoint nonempty open
sets. In particular the empty space is connected.

A subset $A \subseteq X$ is *connected* if it is connected in its subspace
topology, that is, if $A$ is not the union of two disjoint nonempty sets open in $A$.

Equivalently, the only subsets of $X$ that are both open and closed are
$\emptyset$ and $X$. If $U \subseteq X$ is open and closed, then $U$ and
$X \setminus U$ are disjoint open sets with union $X$, so one of them is empty.
Conversely, if $X = U \cup V$ with $U$ and $V$ disjoint, nonempty and open, then
$U = X \setminus V$ is open and closed and is neither $\emptyset$ nor $X$.

Equivalently, every continuous map $f$ from $X$ to the two-point discrete space
$\{0, 1\}$ is constant: the sets $f^{-1}(\{0\})$ and $f^{-1}(\{1\})$ are disjoint
open sets with union $X$, so one of them is empty; and if $X = U \cup V$ with $U$
and $V$ disjoint, nonempty and open, the map that is $0$ on $U$ and $1$ on $V$ is
continuous and not constant.

## Motivation

A connected space cannot be divided into two nonempty open pieces, and this is the property behind the intermediate value theorem. It is preserved by continuous images and by [finite products](../theorems/product-connected.md). It is weaker than [path connectedness](../theorems/path-connected-implies-connected.md): the [topologist's sine curve](../spaces/topologists-sine-curve/index.md) is connected but not path connected. At the other extreme are the [totally disconnected](totally-disconnected.md) spaces, whose only nonempty connected subsets are single points.

## Conventions

- Some authors additionally require a connected space to be nonempty.

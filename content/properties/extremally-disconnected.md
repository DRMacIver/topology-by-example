---
name: Extremally disconnected
aliases: []
cross_ids:
  steen-seebach: extremally-disconnected
  pi-base: P000049
  mathlib: ExtremallyDisconnected
book_bundles: [t2]
lean: ExtremallyDisconnected X
lean_invariant: TopologyByExample.Homeomorph.extremallyDisconnected_iff
references:
  - {source: steen-seebach-2e, locator: "p. 32", note: "requires extremally disconnected spaces to be Hausdorff"}
  - {source: engelking, locator: "Section 6.2, p. 368", note: "requires extremally disconnected spaces to be Hausdorff"}
  - {source: encyclopedia-general-topology, locator: "Article g-1, p. 345", note: "requires extremally disconnected spaces to be regular"}
  - {source: willard, locator: "15G", note: "definition, with no separation axiom"}
forms:
  adjective: extremally disconnected
  predicate: is extremally disconnected
  negation: is not extremally disconnected
  plural: are extremally disconnected
  plural_negation: are not extremally disconnected
---
## Definition

A space $X$ is **extremally disconnected** if the closure of every open subset
of $X$ is open.

Equivalently, disjoint open sets have disjoint closures.

*If closures of open sets are open.* Let $U$ and $V$ be disjoint open sets.
Since $V$ is open and misses $U$, it misses $\overline{U}$; since
$\overline{U}$ is open and misses $V$, it misses $\overline{V}$.

*If disjoint open sets have disjoint closures.* Let $U$ be open and put
$V = X \setminus \overline{U}$, an open set disjoint from $U$. Then
$\overline{V}$ misses $\overline{U}$, so
$V \subseteq \overline{V} \subseteq X \setminus \overline{U} = V$. Hence
$V = \overline{V}$ is closed and $\overline{U} = X \setminus V$ is open.
$\blacksquare$

## Motivation

Extremal disconnectedness is the topological counterpart of completeness for
Boolean algebras: a compact Hausdorff space is extremally disconnected if and
only if its Boolean algebra of clopen sets is complete, and such spaces are
precisely the projective objects in the category of compact Hausdorff spaces.
Every [discrete space is extremally disconnected](../theorems/discrete-implies-extremally-disconnected.md),
and the [Stone–Čech compactification of $\mathbb{N}$](../spaces/stone-cech-naturals/index.md)
is the prototypical non-discrete compact example. Among
[semiregular](semiregular.md) spaces, extremal disconnectedness implies
[zero-dimensionality](../theorems/extremally-disconnected-semiregular-implies-zero-dimensional.md),
and in general it implies being an [F-space](../theorems/extremally-disconnected-implies-f-space.md).

## Conventions

- Some authors also require extremally disconnected spaces to be Hausdorff,
  and others require them to be regular.

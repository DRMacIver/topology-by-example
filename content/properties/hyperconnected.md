---
name: Hyperconnected
aliases: [irreducible, anti-Hausdorff]
cross_ids:
  steen-seebach: hyperconnected
  pi-base: P000039
  mathlib: PreirreducibleSpace
lean: PreirreducibleSpace X
lean_invariant: TopologyByExample.Homeomorph.preirreducibleSpace_iff
references:
  - {source: encyclopedia-general-topology, locator: "Article a-2, p. 9", note: "also calls these spaces irreducible"}
forms:
  adjective: hyperconnected
  predicate: is hyperconnected
  negation: is not hyperconnected
  plural: are hyperconnected
  plural_negation: are not hyperconnected
---
## Definition

A space $X$ is **hyperconnected** if any two nonempty open subsets of $X$
meet. In particular the empty space is hyperconnected.

Equivalently, every nonempty open subset of $X$ is dense, since a set is dense
exactly when it meets every nonempty open set.

Equivalently, $X$ is not the union of two proper closed subsets: closed sets $F$
and $G$ satisfy $F \cup G = X$ with $F \ne X$ and $G \ne X$ exactly when their
complements are disjoint nonempty open sets.

## Motivation

In a hyperconnected space any two nonempty open sets meet, so every nonempty open set is dense. This is the irreducibility condition of algebraic geometry. It is the opposite of separation: a [Hausdorff hyperconnected space has at most one point](../theorems/hyperconnected-t2-implies-subsingleton.md). Every hyperconnected space is [strongly connected](../theorems/hyperconnected-implies-strongly-connected.md), [locally connected](../theorems/open-sets-meet-locally-connected.md) and [extremally disconnected](../theorems/hyperconnected-implies-extremally-disconnected.md).

## Conventions

- Hyperconnected spaces are also called *irreducible*, and sometimes
  *anti-Hausdorff*.

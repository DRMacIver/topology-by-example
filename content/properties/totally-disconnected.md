---
name: Totally disconnected
aliases: [hereditarily disconnected]
cross_ids:
  steen-seebach: totally-disconnected
  pi-base: P000047
  mathlib: TotallyDisconnectedSpace
lean: TotallyDisconnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff
references:
  - {source: willard, locator: "29.1", note: "definition: the components are the points"}
  - {source: engelking, locator: "Section 6.2, p. 360", note: "calls these spaces hereditarily disconnected"}
  - {source: engelking, locator: "Section 6.2, Historical and bibliographic notes, p. 369", note: "uses \"totally disconnected\" for spaces in which the quasi-component of every point is the point itself"}
  - {source: encyclopedia-general-topology, locator: "Article f-6, p. 323", note: "hereditarily disconnected and totally disconnected spaces, in Engelking's sense"}
forms:
  adjective: totally disconnected
  predicate: is totally disconnected
  negation: is not totally disconnected
  plural: are totally disconnected
  plural_negation: are not totally disconnected
---
## Definition

A space $X$ is **totally disconnected** if every [connected](connected.md) subset
of $X$ has at most one point (the empty set counts as connected).

Equivalently, the *component* of every point $x$ (the union of the connected
sets containing $x$) is $\{x\}$. The component is connected (a union of
connected sets with a common point), so in a totally disconnected space it is
$\{x\}$. Conversely, if every component is a point, a connected set containing a
point $x$ lies in the component of $x$, so it is $\{x\}$.

## Motivation

Total disconnectedness is the opposite extreme to [connectedness](connected.md): the space contains no nontrivial connected subsets at all. It is weaker than [total separatedness](totally-separated.md) and [zero-dimensionality](zero-dimensional.md) in general, though for compact Hausdorff spaces all three coincide and define the [Stone spaces](stone-space.md). Totally disconnected spaces arise naturally as spaces of rational or irrational numbers, Cantor sets, and $p$-adic groups.

## Conventions

- Some authors call these spaces *hereditarily disconnected*, and use "totally
  disconnected" for the property that for any two distinct points $x$ and $y$
  some set that is both open and closed contains $x$ but not $y$, which is
  [total separatedness](totally-separated.md)
  ([totally separated spaces are totally disconnected](../theorems/totally-separated-implies-totally-disconnected.md)).

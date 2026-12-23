---
name: Second category
aliases: [of second category in itself, nonmeagre]
cross_ids:
  steen-seebach: second-category
  pi-base: "~P000056"
  mathlib: IsMeagre
lean: '¬ IsMeagre (Set.univ : Set X)'
lean_invariant: TopologyByExample.Homeomorph.secondCategory_iff
references:
  - {source: willard, locator: "25.1", note: "definition"}
forms:
  adjective: of second category
  predicate: is of second category
  negation: is not of second category
  plural: are of second category
  plural_negation: are not of second category
---
## Definition

A set $A \subseteq X$ is *nowhere dense* if its closure has empty interior. A
set is *meagre*, or *of first category*, if it is the union of countably many
nowhere dense sets. A space $X$ is **of second category** if $X$ is not meagre
as a subset of itself.

The empty space is not of second category: it is the union of the empty family
of nowhere dense sets.

Equivalently, the intersection of every countable family of dense open subsets
of $X$ is nonempty.

*If $X$ is meagre.* Write $X = \bigcup_{n \in N} A_n$ with $N$ countable and
each $A_n$ nowhere dense. Each set $G_n = X \setminus \overline{A_n}$ is open,
and it is dense, since a nonempty open set missing $G_n$ would lie in
$\overline{A_n}$, which has empty interior. Their intersection is empty, since
each $G_n$ misses $A_n$ and the sets $A_n$ cover $X$.

*If dense open sets $G_n$, $n \in N$ with $N$ countable, have empty
intersection.* Each closed set $X \setminus G_n$ has empty interior, since a
nonempty open set inside it would miss the dense set $G_n$. So each
$X \setminus G_n$ is nowhere dense, and $X = \bigcup_{n \in N} (X \setminus G_n)$
is meagre.
$\blacksquare$

[A nonempty Baire space is of second category](../theorems/baire-nonempty-implies-second-category.md).

## Motivation

A space is of second category if it is not a countable union of nowhere dense sets. This is enough to show that countably many dense open sets have a common point, but not that such points are dense, which is the [Baire](../theorems/baire-nonempty-implies-second-category.md) property. A single isolated point already makes a space [second category](../theorems/isolated-point-implies-second-category.md). For [homogeneous](../theorems/homogeneous-second-category-implies-baire.md) spaces the two notions agree when the space is nonempty. The [rationals](../spaces/rationals/index.md) are not of second category.

## Conventions

- This property is also called being *of second category in itself*, or
  *nonmeagre*. The qualification matters for a subset $A$ of a space $X$,
  which is of second category in $X$ if it is not meagre as a subset of $X$;
  this can differ from $A$, as a subspace, being of second category (a point of
  $\mathbb{R}$ is meagre in $\mathbb{R}$, but the one-point space is of second
  category).

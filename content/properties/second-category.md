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

Being of second category is a global largeness condition in the sense of Baire category: the space cannot be decomposed into countably many nowhere dense pieces. It is strictly weaker than being a nonempty [Baire](baire.md) space, which requires every nonempty open subset to be of second category, yet it already suffices for existence arguments that produce a point in a countable intersection of dense open sets. Typical examples include [completely metrizable](completely-metrizable.md) and [locally compact](locally-compact.md) Hausdorff nonempty spaces, whereas the rational numbers form a classic first-category space.

## Conventions

- This property is also called being *of second category in itself*, or
  *nonmeagre*. The qualification matters for a subset $A$ of a space $X$,
  which is of second category in $X$ if it is not meagre as a subset of $X$;
  this can differ from $A$, as a subspace, being of second category (a point of
  $\mathbb{R}$ is meagre in $\mathbb{R}$, but the one-point space is of second
  category).

---
name: Baire
aliases: [Baire space]
role: secondary
cross_ids:
  pi-base: P000064
  mathlib: BaireSpace
lean: BaireSpace X
lean_invariant: TopologyByExample.Homeomorph.baireSpace_iff
references:
  - {source: willard, locator: "25.1", note: "definition"}
  - {source: engelking, locator: "Section 3.9, p. 198", note: "definition"}
  - {source: encyclopedia-general-topology, locator: "Article e-6, p. 255", note: "definition"}
forms:
  adjective: Baire
  predicate: is a Baire space
  negation: is not a Baire space
  plural: are Baire spaces
  plural_negation: are not Baire spaces
---
## Definition

A space $X$ is a **Baire space** if the intersection of every countable family
of dense open subsets of $X$ is dense in $X$. In particular the empty space is
a Baire space.

A set $A \subseteq X$ is *nowhere dense* if its closure has empty interior, and
*meagre* if it is the union of countably many nowhere dense sets.
Equivalently, every meagre subset of $X$ has empty interior, that is, no
nonempty open subset of $X$ is meagre.

*If $X$ is a Baire space.* Let $M = \bigcup_{n \in N} A_n$ with $N$ countable
and each $A_n$ nowhere dense. The sets $G_n = X \setminus \overline{A_n}$ are
open and dense, since a nonempty open set missing $G_n$ would lie in
$\overline{A_n}$. Their intersection is dense and disjoint from $M$, so the
open set $\operatorname{int} M$, which misses a dense set, is empty.

*If every meagre set has empty interior.* Let $G_n$, $n \in N$ with $N$
countable, be dense open sets. Each closed set $X \setminus G_n$ has empty
interior, since a nonempty open set inside it would miss the dense set $G_n$,
so it is nowhere dense. The complement of $\bigcap_{n \in N} G_n$ is
$\bigcup_{n \in N} (X \setminus G_n)$, which is meagre and so has empty
interior; hence $\bigcap_{n \in N} G_n$ is dense. $\blacksquare$

[A nonempty Baire space is of second category](../theorems/baire-nonempty-implies-second-category.md).

## Motivation

The Baire property abstracts the conclusion of the Baire category theorem: in
a Baire space, a countable collection of dense open conditions can be satisfied
simultaneously on a dense set, so generic existence arguments succeed. Every
[completely metrizable space is a Baire space](../theorems/completely-metrizable-implies-baire.md),
as is every locally compact Hausdorff space; by contrast,
[the rationals](../spaces/rationals/index.md) fail to be Baire because they
are a countable union of nowhere dense singletons. In functional analysis, the
Baire property underpins the uniform boundedness principle and the open mapping
theorem.

## Conventions

- The name *Baire space* also denotes one particular space,
  [the space $\mathbb{N}^{\mathbb{N}}$ of sequences of natural numbers](../spaces/baire-space/index.md),
  which is a Baire space in the sense above.

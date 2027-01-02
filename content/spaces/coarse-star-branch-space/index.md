---
name: Coarser space of stars and branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.TransversalStars.Coarse.Loose
  module: TopologyByExample.Spaces.TransversalStars
forms:
  subject: the coarser space of stars and branches
---
## Definition

Let $T=\mathbb N^{<\mathbb N}$ be the set of finite words of natural
numbers, with the empty word $\varnothing$ as root. The *parent* of
a nonempty word is obtained by deleting its last letter. The *star*
$S_v$ consists of the words $vk$ obtained by appending one letter
$k$ to $v$. A *branch* consists of all nonempty finite initial
segments of one infinite sequence.

A *test* is a set of nonempty words in which any two distinct words
have different parents and neither word is an initial segment of the other.
Every nonempty word is isolated. A set containing the root is open
exactly when its complement is
covered by finitely many tests. This gives a topology since taking
subsets and finite unions preserves the condition on complements.

The topology is coarser than that of the
[space of stars and branches](../star-branch-space/index.md)
because each test meets each star and each branch at most once.
A set *converges to the root* if every neighbourhood of the root
contains all but finitely many of its points.

## Description

The two spaces have the [same converging sets at the root](results/convergence.md)
and the [same compact sets](results/compact-sets.md). The coarser
space is [not sequential](sequential.md), whereas the original space
is [Fréchet–Urysohn](../star-branch-space/frechet-urysohn.md).

In the coarser topology both the [family of open sets](results/open-codes.md)
and the [family of sets converging to the root](results/convergence-codes.md)
are $F_\sigma$ in the product of discrete two-point spaces indexed
by $T$. The [full transversal dichotomy holds](full-transversal-dichotomy.md)
and the [partial transversal dichotomy fails](partial-transversal-dichotomy.md).
The space has [countable fan tightness](countable-fan-tightness.md)
and [fails countable strong fan tightness](countable-strong-fan-tightness.md).

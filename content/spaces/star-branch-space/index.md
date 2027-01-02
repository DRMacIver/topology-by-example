---
name: Space of stars and branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.TransversalStars.Point
  module: TopologyByExample.Spaces.TransversalStars
forms:
  subject: the space of stars and branches
---
## Definition

Let $T=\mathbb N^{<\mathbb N}$ be the set of finite words of natural
numbers. Its root $\varnothing$ is the empty word. A word $v$ is an
*ancestor* of $w$ if it is an initial segment of $w$, possibly $w$
itself. The *parent* of a nonempty word is obtained by deleting its
last letter. Write $vk$ for the word obtained by appending $k$ to $v$.

The *star* at $v$ is $S_v=\{vk:k\in\mathbb N\}$. A *branch* consists
of all the nonempty finite initial segments of one infinite sequence of
natural numbers.

Every nonempty word is isolated. A set containing $\varnothing$ is
open if it contains all but finitely many words of each star and of
each branch. This gives a topology since the condition passes to
supersets and finite intersections.

Say that a set *converges to the root* if every neighbourhood of the
root contains all but finitely many of its points.

## Description

This [countably infinite](countably-infinite.md)
[Hausdorff](t2.md) space is [Fréchet–Urysohn](frechet-urysohn.md).
It satisfies the [full transversal dichotomy](full-transversal-dichotomy.md).
Following a branch through the stars shows that the
[partial transversal dichotomy fails](partial-transversal-dichotomy.md).
Already the stars at the one-letter words witness
[failure of $\alpha_4$](alpha-4.md).

The [coarser space of stars and branches](../coarse-star-branch-space/index.md)
has the [same converging sets at the root](../coarse-star-branch-space/results/convergence.md)
and the [same compact sets](../coarse-star-branch-space/results/compact-sets.md),
yet is [not sequential](../coarse-star-branch-space/sequential.md).

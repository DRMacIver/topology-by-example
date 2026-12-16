---
name: Cocountable topologies
aliases: [countable complement topology]
parameters: a set $X$
conditions:
  - {id: uncountable, statement: "$X$ is uncountable", lean: Uncountable X, property: "~countable"}
lean:
  binders: "(X : Type u)"
  space: TopologyByExample.CocountableTopology X
  module: TopologyByExample.Theorems.SetTheoretic.Bundle02
references:
  - {source: steen-seebach-2e, locator: "Example 20, p. 50", note: "as the countable complement topology on an uncountable set"}
forms:
  subject: a cocountable topology
---
## Definition

The **cocountable topology** on a set $X$ has as open sets $\emptyset$ and the sets
$U \subseteq X$ with $X \setminus U$ countable. These form a topology: a union of such
sets is empty or contains one of them, so its complement lies inside a countable set,
and the complement of the intersection of two of them is the union of their two
countable complements. The closed sets are the countable sets and $X$ itself.

## Description

If $X$ is countable, every subset is countable and so closed, and the topology is
[discrete](results/countable-discrete.md). The interest lies in uncountable sets.

Whatever the size of $X$, singletons are closed, so the space is [T₁](values/t1.md),
and it is [Lindelöf](values/lindelof.md): any member of an open cover misses only
countably many points. It is also [anticompact](values/anticompact.md): its
[compact sets are exactly the finite sets](results/compact-iff-finite.md). In
particular [a sequence converges only if it is eventually constant](results/convergent-sequences.md):
the space is [sequentially discrete](../../properties/sequentially-discrete.md). So no
path joins two distinct points, since
[sequentially discrete spaces are totally path disconnected](../../theorems/sequentially-discrete-implies-totally-path-disconnected.md).

When $X$ is uncountable, any two nonempty open sets meet, since their complements are
countable and cannot together cover $X$; so the space is
[hyperconnected](values/hyperconnected.md), hence connected, and not Hausdorff. For a
point $x$, the set $X \setminus \{x\}$ is uncountable, so its closure is $X$, but no
sequence in $X \setminus \{x\}$ converges to $x$, since convergent sequences are
eventually constant. So the space is not
[Fréchet–Urysohn](../../properties/frechet-urysohn.md), and hence not first countable,
since [first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md).
A countable set is closed, so it is its
own closure and is not dense: the space is
[not separable](values/not-separable.md), although it is Lindelöf. So a Lindelöf
space need not be separable, the opposite failure to that of the
[Sorgenfrey plane](../../spaces/sorgenfrey-plane/index.md), which is separable but
not Lindelöf. A nowhere dense set has a closure other than $X$, so it is countable,
and $X$ is not a countable union of countable sets: the space is
[of second category](values/second-category.md). It is not σ-compact, since
[an anticompact σ-compact space is countable](../../theorems/anticompact-sigma-compact-implies-countable.md).

On the real line the cocountable topology is neither coarser nor finer than the usual
one: the set of irrational numbers is open in it but not in the usual topology, and
the interval $(0, 1)$ is open in the usual topology but not in it. The two behave very
differently. The cocountable line is connected but no path joins two of its points,
Lindelöf but not separable, and no sequence converges except trivially.

---
name: Cocountable topologies
aliases: [countable complement topology]
parameters: a set $X$
conditions:
  - {id: uncountable, statement: "$X$ is uncountable", lean: Uncountable X, property: "~countable"}
lean:
  binders: "(X : Type u)"
  space: TopologyByExample.CocountableTopology X
  module: TopologyByExample.Theorems.CocountableTopology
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

Whatever the size of $X$, singletons are closed, so the space is [T₁](values/t1.md), and
it is [Lindelöf](values/lindelof.md): any member of an open cover misses only
countably many points. It is also [anticompact](values/anticompact.md): the
[compact sets are exactly the finite sets](results/compact-iff-finite.md). In particular
[a sequence converges only if it is eventually constant](results/convergent-sequences.md),
so sequences cannot detect the topology. When $X$ is uncountable, a point $x$ lies
in the closure of $X \setminus \{x\}$ but is the limit of no sequence in it, so the
space is not first countable.

When $X$ is uncountable, any two nonempty open sets meet, since their complements are
countable and cannot together cover $X$; so the space is
[hyperconnected](values/hyperconnected.md), hence connected, and not Hausdorff. A
countable set is closed, so it is its own closure and is not dense: the space is
[not separable](values/not-separable.md), although it is Lindelöf. So a Lindelöf space
need not be separable, the opposite failure to that of the
[Sorgenfrey plane](../../spaces/sorgenfrey-plane/index.md), which is separable but
not Lindelöf. A nowhere dense set has a closure other than
$X$, so it is countable, and $X$ is not a countable union of countable sets: the space
is [of second category](values/second-category.md). Its compact sets are finite, so it
is not σ-compact, and no path joins two distinct points.

On the real line the cocountable topology is neither coarser nor finer than the
usual one: the set of irrational numbers is open in it but not in the usual topology,
and the interval $(0, 1)$ is open in the usual topology but not in it. It contrasts sharply
with the usual line: it is connected, but no path joins two of its points; it is
Lindelöf, but not separable; and no sequence converges except trivially.

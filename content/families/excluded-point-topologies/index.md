---
name: "Excluded point topologies"
aliases: [excluded point topology]
parameters: "a set $X$ of ordinary points"
conditions:
  - id: nonempty
    statement: "$X$ is nonempty"
    lean: Nonempty X
    property: "~subsingleton"
  - id: nontrivial
    statement: "$X$ has at least two points"
    lean: Nontrivial X
    implies: [nonempty]
  - {id: countable, statement: "$X$ is countable", lean: Countable X, property: countable}
  - id: uncountable
    statement: "$X$ is uncountable"
    lean: Uncountable X
    property: "~countable"
    implies: [nontrivial]
    implies_proof: "TopologyByExample.nontrivial_of_uncountable X"
lean:
  binders: "(X : Type u) [TopologicalSpace X] [DiscreteTopology X]"
  space: TopologyByExample.ClosedExtension X
  module: TopologyByExample.Theorems.ExcludedPointTopologies
references:
  - {source: steen-seebach-2e, locator: "Examples 13-15, pp. 47-48", note: "the finite, countable and uncountable excluded point topologies"}
  - {source: steen-seebach-2e, locator: "Example 16, item 8, p. 48", note: "the excluded point topology as the open extension, in the terminology there, of a discrete space"}
forms:
  subject: an excluded point topology
---
## Definition

Let $X$ be a set and let $p$ be a point not in $X$. The **excluded point
topology** on $X \cup \{p\}$ has as open sets the whole space and every subset of
$X$, that is, every set that does not contain $p$. These form a topology: a union
of sets missing $p$ misses $p$, and a union one of whose members is the whole
space is the whole space; an intersection of two open sets misses $p$ unless both
are the whole space. The point $p$ is the *excluded point*, and the points of $X$
are the *ordinary points*.

Any set with a chosen point arises in this way, taking $X$ to be the set of the
other points. Equivalently, the space is obtained from $X$ with the discrete
topology by adding one point whose only neighbourhood is the whole space.

## Description

The excluded point topology turns the particular point topology inside out: there
$p$ lies in every nonempty open set, here it lies in every nonempty closed set.
Indeed [the closed sets are $\emptyset$ and the sets containing $p$](results/closed-sets.md),
and [the closure of a nonempty set is the set with $p$ added](results/closure.md).
The only open set containing $p$ is the whole space, so the space is
[compact](values/compact.md) whatever the size of $X$, and
[every sequence converges to $p$](results/sequences.md). Any two nonempty closed
sets meet at $p$, so the space is [ultraconnected](values/ultraconnected.md).
Every intersection of open sets is either the whole space or a set missing $p$,
so the space is [Alexandrov](values/alexandrov.md): each point has a smallest open
neighbourhood, $\{x\}$ for an ordinary point $x$ and the whole space for $p$.

When $X$ is empty the space is the
[one-point space](../../spaces/one-point-space/index.md), and when $X$ is a single
point it is the [Sierpiński space](../../spaces/sierpinski-space/index.md), whose
open sets are $\emptyset$, the ordinary point and the whole space. Once $X$ is
nonempty, $p$ is the only point that is not isolated, so the space is
[almost discrete](values/almost-discrete.md): every ordinary point is open, and
$\{p\}$ is closed but not open. The space is T₀, since of two distinct points at
least one is an ordinary point $x$, and the open set $\{x\}$ contains it and not the
other; it is not T₁, since [the closure of $\{x\}$ is $\{x, p\}$](results/closure.md).
Once $X$ has two points, two ordinary points are disjoint open sets, so the space is
not hyperconnected, though it is connected, indeed ultraconnected. The singletons of
ordinary points are then regular open, and together with the whole space they form a
base, so the space is [semiregular](values/semiregular.md). It is not regular: the closed set
$\{p\}$ and an ordinary point outside it have no disjoint neighbourhoods, since the
only neighbourhood of $p$ is the whole space.

The size of $X$ decides the rest. If $X$ is countable, the space is
[countable](values/countable.md), and the smallest open neighbourhoods of its
points form a countable base, since every open set is the union of the smallest
open neighbourhoods of its points. If $X$ is [uncountable](values/uncountable.md), the ordinary points
are uncountably many disjoint nonempty open sets, so the space does not satisfy
the countable chain condition and is not separable, although it is compact and
first countable.

Other authors name the two one-point extensions of a space the opposite way round.
They call the construction that adds a point whose only neighbourhood is the whole
space the *open extension*, so that an excluded point topology is the open extension
of a discrete space, and the construction that adds a point lying in every nonempty
open set the *closed extension*, so that a particular point topology is the closed
extension of a discrete space. Here the name
[open extension](../../operators/open-extension.md) is given to the second
construction, the one that yields the particular point topologies.

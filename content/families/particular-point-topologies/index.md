---
name: "Particular point topologies"
aliases: [particular point topology, included point topology]
parameters: "a set $X$ of ordinary points"
conditions:
  - {id: nontrivial, statement: "$X$ has at least two points", lean: Nontrivial X}
  - {id: finite, statement: "$X$ is finite", lean: Finite X, property: finite}
  - {id: countable, statement: "$X$ is countable", lean: Countable X, property: countable}
  - {id: infinite, statement: "$X$ is infinite", lean: Infinite X, property: "~finite"}
  - id: uncountable
    statement: "$X$ is uncountable"
    lean: Uncountable X
    property: "~countable"
    implies: [infinite]
lean:
  binders: "(X : Type u) [TopologicalSpace X] [DiscreteTopology X]"
  space: TopologyByExample.OpenExtension X
  module: TopologyByExample.Theorems.ParticularPointTopologies
references:
  - {source: steen-seebach-2e, locator: "Examples 8-10, pp. 44-46", note: "the finite, countable and uncountable particular point topologies"}
forms:
  subject: a particular point topology
---
## Definition

Let $X$ be a set and let $p$ be a point not in $X$. The **particular point
topology** on $X \cup \{p\}$ has as open sets $\emptyset$ and every set that
contains $p$. These form a topology: a union of sets containing $p$ contains
$p$, and so does an intersection of two of them. The point $p$ is the
*particular point*, and the points of $X$ are the *ordinary points*.

Any set with a chosen point arises in this way, taking $X$ to be the set of the
other points. The space is the
[open extension](../../operators/open-extension.md) of $X$ with the discrete
topology: its open sets are $\emptyset$ and the sets $U \cup \{p\}$ with
$U \subseteq X$.

## Description

A particular point topology is about as far from Hausdorff as a topology can be
while still separating points in the weakest sense. Every nonempty open set
contains $p$, so [any two nonempty open sets meet](values/hyperconnected.md),
and $p$ is [dense](../../theorems/open-extension-point-dense.md). The closed sets
are $X \cup \{p\}$ and the subsets of $X$, and
[each closed set other than the whole space is a discrete subspace](results/proper-closed-sets-discrete.md).
Every point $x$ has the smallest open neighbourhood $\{x, p\}$, so the space is
[Alexandrov](values/alexandrov.md); the map from $[0, 1]$ sending $1$ to $x$
and every other number to $p$ is continuous, so the space is
[path connected](../../theorems/open-extension-path-connected.md).
Every nonempty set of points contains an isolated point of itself, $p$ if it
contains $p$ and any of its points otherwise, so the space is
[scattered](values/scattered.md).

When $X$ is a single point the space is the
[Sierpiński space](../../spaces/sierpinski-space/index.md), and when $X$ is
empty it is the [one-point space](../../spaces/one-point-space/index.md); the family's interest begins with two ordinary
points. Then two ordinary points are disjoint closed sets, so the space is
[not ultraconnected](values/not-ultraconnected.md), although it is connected and
indeed hyperconnected.

The size of $X$ decides the rest. If $X$ is finite, the space is finite and so
compact. If $X$ is infinite, the set $X$ is an infinite set with
[no accumulation point](values/not-limit-point-compact.md), so the space is not
limit point compact, and
[it is compact exactly when $X$ is finite](results/compact-iff-finite.md). Yet
every continuous real function on it is constant, since any two nonempty open
sets meet. If $X$ is countable, the space is countable, and the smallest open
neighbourhoods $\{x, p\}$ and $\{p\}$ form a countable base.
If $X$ is uncountable, the open cover by the sets $\{x, p\}$ has no countable
subcover, and the space is [not Lindelöf](values/not-lindelof.md), although the
single point $p$ is dense, so it is separable.

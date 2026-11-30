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
  space: TopologyByExample.ClosedExtension X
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
other points. The space is the [closed extension](../../operators/closed-extension.md)
of $X$ with the discrete topology: its open sets are $\emptyset$ and the sets
$U \cup \{p\}$ with $U \subseteq X$.

## Description

Every nonempty open set contains $p$, so
[any two nonempty open sets meet](values/hyperconnected.md), and $p$ is
[dense](../../theorems/closed-extension-point-dense.md). The space is far from
Hausdorff, yet it is [scattered](values/scattered.md) and so
[T₀](../../theorems/scattered-implies-t0.md). Its closed sets are $X \cup \{p\}$
and the subsets of $X$, and
[each closed set other than the whole space is a discrete subspace](results/proper-closed-sets-discrete.md).
Every point $x \in X$ has the smallest open neighbourhood $\{x, p\}$, and $p$ has
$\{p\}$, so the space is [Alexandrov](values/alexandrov.md). The map from $[0, 1]$
sending $1$ to $x$ and every other number to $p$ is continuous, so the space is
[path connected](../../theorems/closed-extension-path-connected.md).

When $X$ is empty the space is the
[one-point space](../../spaces/one-point-space/index.md), and when $X$ is a single
point it is the [Sierpiński space](../../spaces/sierpinski-space/index.md). With
two ordinary points $a$ and $b$, the sets $\{a\}$ and $\{b\}$ are disjoint closed
sets, so the space is [not ultraconnected](values/not-ultraconnected.md), although
it is connected and indeed hyperconnected.

The size of $X$ decides the rest. If $X$ is [finite](values/finite.md), so is the
space, which is therefore [compact](../../theorems/finite-implies-compact.md). If
$X$ is infinite, then $X$ has
[no accumulation point](values/not-limit-point-compact.md), so the space is not
limit point compact, and
[it is compact exactly when $X$ is finite](results/compact-iff-finite.md). Whatever
the size of $X$,
[every continuous real function on the space is constant](../../theorems/hyperconnected-implies-strongly-connected.md).
If $X$ is [countable](values/countable.md), the sets $\{x, p\}$ for $x \in X$ and
$\{p\}$ form a countable base: a nonempty open set $U$ contains $p$, so it is the
union of $\{p\}$ and the sets $\{x, p\}$ for $x \in U \cap X$. If $X$ is
[uncountable](values/uncountable.md), the open cover by
the sets $\{x, p\}$ has no countable subcover, so the space is
[not Lindelöf](values/not-lindelof.md), although $p$ is dense and the space is
separable.

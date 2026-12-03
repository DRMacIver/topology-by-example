---
name: "Finite particular point topology with at least three points"
aliases: [finite particular point topology, particular point topology on three points]
family: particular-point-topologies
hypothesis: [finite, nontrivial]
hypothesis_phrase: "$X$ is finite with at least two points"
order: 1
witness: {X: Bool}
example: "two ordinary points, giving a three-point space"
cross_ids:
  steen-seebach: [8]
  pi-base: S000007
construction: base
lean:
  module: TopologyByExample.Theorems.ParticularPointTopologies
forms:
  subject: a finite particular point topology with at least three points
---
## Definition

The particular point topology on $X \cup \{p\}$ with $X$ finite and with at least two
points: a finite set of at least three points whose open sets are $\emptyset$ and the
sets containing the chosen point $p$. Two such spaces with the same number of points
are homeomorphic, by any bijection fixing $p$. The example is the three-point space
$\{p, a, b\}$ with open sets $\emptyset$, $\{p\}$, $\{p, a\}$, $\{p, b\}$ and
$\{p, a, b\}$.

## Description

Being [finite](../../families/particular-point-topologies/values/finite.md), the space is
[compact](../../theorems/finite-implies-compact.md) and
[second countable](../../theorems/finite-implies-second-countable.md). It is
[hyperconnected](../../families/particular-point-topologies/values/hyperconnected.md), hence connected and even
[path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), but
[not ultraconnected](../../families/particular-point-topologies/values/not-ultraconnected.md): any two distinct points $a, b \in X$ give disjoint
closed sets $\{a\}$ and $\{b\}$. With fewer ordinary points the space is the
[one-point space](../one-point-space/index.md) or the
[Sierpiński space](../sierpinski-space/index.md), both of which are ultraconnected, so
three points is the smallest size at which this failure occurs.

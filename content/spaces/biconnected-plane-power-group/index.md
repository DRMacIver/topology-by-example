---
name: Biconnected dense subgroup of a power of the plane
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
lean:
  type: TopologyByExample.BiconnectedGroups.Example
  module: TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
forms:
  subject: the biconnected dense subgroup of a power of the plane
---
## Definition

Fix an index set $I$ of cardinality $\mathfrak{c}$. The space is a subgroup $G$ of the product
$(\mathbb{R}^2)^I$, closed under multiplication by rationals, with the subspace topology. It is
the rational span of a countable dense *seed* together with points added by a transfinite
recursion of length $\mathfrak{c}$. In each coordinate the parabola $y = x^2 + 1$ separates the
plane. Each coordinate $i \in I$ carries a colouring of the seed in two colours and finitely many
*sign requests*, each naming a stage of the recursion and a side of the parabola. The seed is
chosen so that, in every coordinate $i$, the only points of its rational span lying on the parabola
at $i$ are seed points, all of one colour for the colouring carried by $i$. The recursion adds
points that meet every disconnection of the group built so far, while preserving this property of
the parabolas and honouring, on all but countably many coordinates, the sign requests that name
the stage at which each point is added.

## Description

The group $G$ is [biconnected](biconnected.md), [Hausdorff](t2.md), [separable](separable.md) and
[submetrizable](submetrizable.md), and it has [cardinality $\mathfrak{c}$](cardinality-c.md). Being
dense in an uncountable product of planes, it is [not first countable](first-countable.md) and
[not pseudocompact](pseudocompact.md), and it [has a nontrivial convergent
sequence](has-nontrivial-convergent-sequence.md). It also has [uncountable
tightness](countable-tightness.md). It is a group under addition, and [admits a topological group
structure](admits-topological-group-structure.md).

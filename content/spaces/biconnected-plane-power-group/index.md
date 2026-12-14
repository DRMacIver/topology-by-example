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
the rational span of a countable dense seed together with $\mathfrak{c}$ further points added by a
transfinite recursion of length $\mathfrak{c}$. In each coordinate the parabola $y = x^2 + 1$
separates the plane, and the seed is chosen so that the rational span meets each such parabola
only in a prescribed countable set of points whose colours, for any splitting of the seed, are
eventually monochromatic. The points added during the recursion meet every separation of the
product that a disconnection of a connected subset of $G$ would require, which forces any two
nondegenerate connected subsets to meet.

## Description

The group $G$ is [biconnected](biconnected.md), [Hausdorff](t2.md), [separable](separable.md) and
[submetrizable](submetrizable.md), and it has [cardinality $\mathfrak{c}$](cardinality-c.md). Being
dense in an uncountable product of planes, it is [not first countable](first-countable.md) and
[not pseudocompact](pseudocompact.md), and it [has a nontrivial convergent
sequence](has-nontrivial-convergent-sequence.md). It also has [uncountable
tightness](countable-tightness.md) and contains a closed discrete subset of cardinality
$\mathfrak{c}$.

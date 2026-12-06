---
name: Lexicographic binary cube of weight $\mathfrak{c}$ and size $> \mathfrak{c}$
aliases: [Minimal supercontinuum lexicographic binary cube]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LexicographicCubeKappa.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.LexicographicCubeKappa.nontrivial
lean:
  type: TopologyByExample.LexicographicCubeKappa.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
forms:
  subject: the lexicographic binary cube of weight $\mathfrak{c}$ and cardinality exceeding $\mathfrak{c}$
---
## Definition

Let $\kappa = \min\{\lambda : 2^{\lambda} > \mathfrak{c}\}$ (so $\aleph_1 \le \kappa \le \mathfrak{c}$). The **lexicographic binary cube** $\{0, 1\}^{\kappa}_{\mathrm{lex}}$ is the set of functions from the initial ordinal of $\kappa$ to $\{0, 1\}$, equipped with the lexicographic order and its order topology.

## Description

As a complete bounded linear order, $\{0, 1\}^{\kappa}_{\mathrm{lex}}$ is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [linearly orderable](../../properties/linearly-orderable.md), and [zero-dimensional](../../properties/zero-dimensional.md). By minimality of $\kappa$, the eventually constant functions have cardinality at most $\mathfrak{c}$ and yield a basis of [weight at most continuum](../../properties/weight-at-most-c.md), whereas the full space has cardinality $2^{\kappa} > \mathfrak{c}$ and therefore fails [cardinality at most continuum](../../properties/cardinality-at-most-c.md).

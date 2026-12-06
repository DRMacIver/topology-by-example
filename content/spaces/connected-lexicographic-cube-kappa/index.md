---
name: Connected lexicographic binary cube of weight $\mathfrak{c}$ and size $> \mathfrak{c}$
aliases: [Jump-quotient of the minimal supercontinuum lexicographic binary cube]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.ConnectedLexicographicCubeKappa.nontrivial
lean:
  type: TopologyByExample.ConnectedLexicographicCubeKappa.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
forms:
  subject: the connected lexicographic binary cube of weight $\mathfrak{c}$ and cardinality exceeding $\mathfrak{c}$
---
## Definition

Let $\kappa = \min\{\lambda : 2^{\lambda} > \mathfrak{c}\}$, and form the quotient of the [lexicographic binary cube](../lexicographic-cube-kappa/index.md) $\{0, 1\}^{\kappa}_{\mathrm{lex}}$ obtained by identifying each adjacent jump pair $(a, b)$ to a single point, equipped with the induced order topology.

## Description

Collapsing every adjacent jump turns $\{0, 1\}^{\kappa}_{\mathrm{lex}}$ into a dense complete bounded linear order, which is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), and [linearly orderable](../../properties/linearly-orderable.md). It retains [weight at most continuum](../../properties/weight-at-most-c.md) while having cardinality $2^{\kappa} > \mathfrak{c}$.

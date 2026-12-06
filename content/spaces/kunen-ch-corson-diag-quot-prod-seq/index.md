---
name: Diagonal quotient of Kunen’s Corson compactum squared times $\omega + 1$
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.KunenChCorsonDiagQuotProdSeq.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.KunenChCorsonDiagQuotProdSeq.nontrivial
lean:
  type: TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 22 (Gardner and Pfeffer), §5.10
  - source: encyclopedia-general-topology
    locator: Corson compacta
forms:
  subject: the diagonal quotient of Kunen’s Corson compactum squared times $\omega + 1$
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md) and let $K$ be [the ccc Corson compactum under CH](../kunen-ch-corson-compactum/index.md). Collapse the diagonal $\Delta_K = \{(x, x) : x \in K\}$ of $K \times K$ to a single point to form the quotient $Q = (K \times K) / \Delta_K$. This space is the product $Q \times (\omega + 1)$ with the convergent sequence $\omega + 1$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [Corson compact](../../properties/corson-compact.md), of [weight at most continuum](../../properties/weight-at-most-c.md), and satisfies the [countable chain condition](../../properties/countable-chain-condition.md), yet is [not first countable](../../properties/first-countable.md), [not completely normal](../../properties/completely-normal.md), and [not separable](../../properties/separable.md).

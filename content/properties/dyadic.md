---
name: Dyadic
aliases: [Dyadic compactum]
role: secondary
lean: TopologyByExample.DyadicSpace X
lean_invariant: TopologyByExample.Homeomorph.dyadicSpace_iff
forms:
  adjective: dyadic
  predicate: is dyadic
  negation: is not dyadic
  plural: are dyadic
  plural_negation: are not dyadic
---
## Definition

A space $X$ is **dyadic** if it is [compact](compact.md) and
[Hausdorff](t2.md), and either empty or a continuous image of a Cantor cube
$\{0, 1\}^{\kappa}$ with the product topology for some index set $\kappa$.

## Motivation

Every compact metrizable space is [dyadic](../theorems/compact-metrizable-implies-dyadic.md), being a continuous image of the Cantor set when it is nonempty. Dyadic spaces extend this description to larger weights, using arbitrary powers of the two-point discrete space. They satisfy the [countable chain condition](../theorems/dyadic-implies-ccc.md), and local countability conditions make them metrizable again: a dyadic space is metrizable as soon as it is [first countable](../theorems/dyadic-first-countable-implies-metrizable.md), or merely [countably tight](../theorems/dyadic-countable-tightness-implies-metrizable.md).

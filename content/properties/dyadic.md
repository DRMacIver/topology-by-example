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

Every nonempty compact [metrizable](metrizable.md) space is a continuous image of the Cantor set $\{0, 1\}^{\aleph_0}$; dyadic spaces generalise this to arbitrary weights by replacing $\{0, 1\}^{\aleph_0}$ with a Cantor cube $\{0, 1\}^\kappa$. Every compact Hausdorff topological group is dyadic, and every dyadic space satisfies the [countable chain condition](countable-chain-condition.md). Dyadic spaces thus form a well-behaved class of non-metrizable compacta that retain many of the structural properties of compact metric spaces.

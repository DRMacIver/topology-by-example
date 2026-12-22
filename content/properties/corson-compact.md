---
name: Corson compact
aliases: []
role: secondary
cross_ids:
  pi-base: P000077
lean: TopologyByExample.CorsonCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.corsonCompactSpace_iff
forms:
  adjective: Corson compact
  predicate: is Corson compact
  negation: is not Corson compact
  plural: are Corson compact
  plural_negation: are not Corson compact
---
## Definition

A space $X$ is **Corson compact** if it is [compact](compact.md) and
[Hausdorff](t2.md), and embeds topologically into the $\Sigma$-product
$\Sigma(\mathbb{R}^\Gamma) = \{f \in \mathbb{R}^\Gamma : \{\gamma \in \Gamma : f(\gamma) \ne 0\}\text{ is countable}\}$
of real lines equipped with the product topology, for some set $\Gamma$.

## Motivation

Corson compacta form a well-behaved class of non-metrizable compact Hausdorff spaces arising in Banach space theory and functional analysis, generalising [Eberlein compact](eberlein-compact.md) spaces (weakly compact subsets of Banach spaces). Every Corson compact space is [Fréchet–Urysohn](frechet-urysohn.md), and a Corson compact space with the [countable chain condition](countable-chain-condition.md) is metrizable under Martin's axiom, linking the class to set-theoretic topology.

---
name: Eberlein compact
aliases: []
role: secondary
cross_ids:
  pi-base: P000091
lean: TopologyByExample.EberleinCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.eberleinCompactSpace_iff
forms:
  adjective: Eberlein compact
  predicate: is Eberlein compact
  negation: is not Eberlein compact
  plural: are Eberlein compact
  plural_negation: are not Eberlein compact
---
## Definition

A space $X$ is **Eberlein compact** if it is [compact](compact.md) and
[Hausdorff](t2.md), and embeds topologically into the subspace
$c_0(\Gamma) = \{f \in \mathbb{R}^\Gamma : \forall \varepsilon > 0,\; \{\gamma \in \Gamma : |f(\gamma)| \ge \varepsilon\}\text{ is finite}\}$
of $\mathbb{R}^\Gamma$ equipped with the product topology, for some set $\Gamma$.

Equivalently, $X$ is homeomorphic to a weakly compact subset of a Banach space.

## Motivation

Eberlein compact spaces are the compact spaces that arise as weakly compact subsets of Banach spaces, so they connect general topology with functional analysis. Every [compact metrizable](../theorems/compact-metrizable-implies-eberlein-compact.md) space is of this kind, and every Eberlein compact space is [Corson compact](../theorems/eberlein-compact-implies-corson-compact.md), hence [Fréchet–Urysohn](frechet-urysohn.md). An Eberlein compact space with the [countable chain condition](../theorems/eberlein-compact-ccc-implies-metrizable.md) is metrizable.

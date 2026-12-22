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

Eberlein compact spaces connect general topology with functional analysis by characterising the compact spaces that arise as weakly compact subsets of Banach spaces. Every compact [metrizable](metrizable.md) space is Eberlein compact, and every Eberlein compact space is [Fréchet–Urysohn](frechet-urysohn.md) and has a dense metrizable $G_\delta$ subspace. They therefore form a well-behaved class of non-metrizable compact Hausdorff spaces with strong sequential and covering properties.

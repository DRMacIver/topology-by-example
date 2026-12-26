---
name: Initial chains of an Aronszajn tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.InitialChains.Space
  module: TopologyByExample.Spaces.InitialChains
forms:
  subject: the space of initial chains of an Aronszajn tree
---
## Definition

Fix an [Aronszajn tree](../../glossary/set-theoretic-trees.md) $T$.
The properties proved here hold for every choice of $T$.
Let $X$ be the set of downward closed chains $C\subseteq T$, including
the empty chain.
For each countable ordinal $\alpha$ let $H_\alpha$ be the set of chains
meeting level $\alpha$, and for each node $t$ let $K_t$ be the set of
chains containing $t$. Take as an open subbase all the sets
$$
H_\alpha,\qquad X\setminus K_t.
$$
Thus one can require a chain to reach a given level without specifying
which node it passes through there.

## Description

This [compact](compact.md) [first countable](first-countable.md)
space is [nonseparable](separable.md), although
[every open set is a countable union of closed sets](gdelta-space.md).
Taking its product with the cofinite natural numbers and
[adjoining one point](../compact-gdelta-uncountable-tightness/index.md)
gives a compact $G_\delta$ space of uncountable tightness.

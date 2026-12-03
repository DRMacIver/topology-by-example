---
name: Fortissimo space of cardinality $\aleph_2$
aliases: []
family: fortissimo-spaces
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 3
witness:
  X: TopologyByExample.FortissimoCardinalities.AlephTwo
witness_proofs:
  uncountable: TopologyByExample.FortissimoCardinalities.alephTwo_uncountable
example: 'the ordinals below $\omega_2$ with one point added'
example_name: 'the fortissimo space of cardinality $\aleph_2$'
cross_ids:
  pi-base: S000157
construction: base
lean:
  module: TopologyByExample.Spaces.FortissimoCardinalities
forms:
  subject: 'the fortissimo space of cardinality $\aleph_2$'
references:
- source: pi-base
  locator: S000157
---
## Definition

Take the set $\omega_2$ of ordinals of cardinality at most $\aleph_1$ and adjoin a point $p \notin \omega_2$. In the **fortissimo space of cardinality $\aleph_2$**, every subset of $\omega_2$ is open (so every ordinal is isolated), and a subset containing $p$ is open if and only if its complement is countable. This is the [fortissimo topology](../../families/fortissimo-spaces/index.md) on an uncountable set of cardinality $\aleph_2$.

## Description

Like every uncountable fortissimo space, this space is [Lindelöf](../../families/fortissimo-spaces/values/lindelof.md), [zero-dimensional](../../families/fortissimo-spaces/values/zero-dimensional.md), [almost discrete](../../families/fortissimo-spaces/values/almost-discrete.md), [anticompact](../../families/fortissimo-spaces/values/anticompact.md), and [not extremally disconnected](../../families/fortissimo-spaces/values/not-extremally-disconnected.md). Its cardinality is [$\aleph_2$](results/cardinality.md), so it has cardinality [at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md). Whether its cardinality [equals the continuum](cardinality-c.md) or is [strictly less than the continuum](cardinality-less-than-c.md) is independent of ZFC: the former holds [if and only if $\mathfrak{c} = \aleph_2$](results/continuum-cardinality.md), and the latter holds [if and only if $\aleph_2 < \mathfrak{c}$](results/less-than-continuum.md).

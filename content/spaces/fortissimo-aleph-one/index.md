---
name: Fortissimo space of cardinality $\aleph_1$
aliases: []
family: fortissimo-spaces
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 2
witness:
  X: TopologyByExample.FortissimoCardinalities.AlephOne
witness_proofs:
  uncountable: TopologyByExample.FortissimoCardinalities.alephOne_uncountable
example: 'the ordinals below $\omega_1$ with one point added'
example_name: 'the fortissimo space of cardinality $\aleph_1$'
cross_ids:
  pi-base: S000155
construction: base
lean:
  module: TopologyByExample.Spaces.FortissimoCardinalities
forms:
  subject: 'the fortissimo space of cardinality $\aleph_1$'
references:
- source: pi-base
  locator: S000155
---
## Definition

Take the set $\omega_1$ of countable ordinals and adjoin a point $p \notin \omega_1$. In the **fortissimo space of cardinality $\aleph_1$**, every subset of $\omega_1$ is open (so every ordinal is isolated), and a subset containing $p$ is open if and only if its complement is countable. This is the [fortissimo topology](../../families/fortissimo-spaces/index.md) on an uncountable set of cardinality $\aleph_1$.

## Description

Like every uncountable fortissimo space, this space is [Lindelöf](../../families/fortissimo-spaces/values/lindelof.md), [zero-dimensional](../../families/fortissimo-spaces/values/zero-dimensional.md), [almost discrete](../../families/fortissimo-spaces/values/almost-discrete.md), [anticompact](../../families/fortissimo-spaces/values/anticompact.md), and [not extremally disconnected](../../families/fortissimo-spaces/values/not-extremally-disconnected.md). Its cardinality is [$\aleph_1$](results/cardinality.md), so it has cardinality [at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), while whether it has [cardinality continuum](cardinality-c.md) or [strictly less than continuum](cardinality-less-than-c.md) is independent of ZFC and decided by the [continuum hypothesis](../../axioms/ch.md).

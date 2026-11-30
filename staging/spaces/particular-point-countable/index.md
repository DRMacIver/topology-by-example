---
name: "Countable particular point topology"
aliases: [particular point topology on the natural numbers, countably infinite particular point topology]
family: particular-point-topologies
hypothesis: [countable, infinite]
hypothesis_phrase: "$X$ is countably infinite"
order: 2
witness: {X: ℕ}
example: "the natural numbers $\\mathbb{N}$ as ordinary points"
cross_ids:
  steen-seebach: [9]
  pi-base: S000008
construction: base
lean:
  module: TopologyByExample.Theorems.ParticularPointTopologies
forms:
  subject: the countable particular point topology
---
## Definition

The particular point topology on $X \cup \{p\}$ with $X$ countably infinite: the
open sets are $\emptyset$ and the sets containing $p$. Any bijection between two
countably infinite sets, extended by fixing $p$, is a homeomorphism, so every
such space is homeomorphic to the example, with $\mathbb{N}$ as the set of
ordinary points.

## Description

The space is countable and second countable, but not compact, although it is
hyperconnected, so that every continuous real function on it is constant. The
infinite set $X$ has no accumulation point, so the space is not limit point
compact, while the single point $p$ is dense.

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

The particular point topology on $X \cup \{p\}$ with $X$ countably infinite: the open
sets are $\emptyset$ and the sets containing $p$. A bijection between two countably
infinite sets, extended by fixing $p$, is a homeomorphism, so every such space is
homeomorphic to the one with $\mathbb{N}$ as its set of ordinary points.

## Description

The space is [countable](../../families/particular-point-topologies/values/countable.md) and
[second countable](../../theorems/countable-first-countable-implies-second-countable.md), but not compact, since $X$ is infinite.
The infinite set $X$ has no accumulation point, so the space is
[not limit point compact](../../families/particular-point-topologies/values/not-limit-point-compact.md),
while the single point $p$ is dense. It is
[hyperconnected](../../families/particular-point-topologies/values/hyperconnected.md),
so it is [strongly connected](../../theorems/hyperconnected-implies-strongly-connected.md): every continuous real function on it is constant.

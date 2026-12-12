---
name: Countable metric hedgehog
aliases: [metric hedgehog of spininess $\aleph_0$]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.Spaces.CountableMetricHedgehog.not_compact)"}
lean:
  type: TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog
  module: TopologyByExample.Spaces.CountableMetricHedgehog
forms:
  subject: the countable metric hedgehog
---
## Definition

The subspace of $\ell^1(\mathbb{N})$ consisting of all sequences $x = (x_i)_{i \in \mathbb{N}}$ with $0 \le x_i \le 1$ for every $i$ and at most one nonzero coordinate. Equivalently, it is the union of countably many copies of the closed unit interval $[0,1]$ glued at $0$, equipped with the $\ell^1$ metric.

## Description

The countable metric hedgehog is a noncompact, locally connected, completely metrizable separable space that nevertheless has the fixed-point property: any continuous self-map that moves the origin into a spine restricts and projects to a continuous self-map of that spine, yielding a nonzero fixed point by the intermediate value theorem.

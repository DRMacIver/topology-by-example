---
name: Real-indexed sequential fan
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.ContinuumSequentialFan.instNonempty
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.ContinuumSequentialFan.instNontrivial
lean:
  type: TopologyByExample.ContinuumSequentialFan
  module: TopologyByExample.Spaces.CuratedPruningPass2Spaces
forms:
  subject: the real-indexed sequential fan
---
## Definition

Take a distinguished point $\infty$ together with $\mathbb{R} \times \mathbb{N}$. Declare every point of $\mathbb{R} \times \mathbb{N}$ isolated, and declare a set $U$ containing $\infty$ to be open if there exists a function $f \colon \mathbb{R} \to \mathbb{N}$ such that $(r, n) \in U$ for all $r \in \mathbb{R}$ and $n \ge f(r)$.

## Description

This [Hausdorff](t2.md) space has [cardinality $\mathfrak{c}$](cardinality-c.md), does not have [weight at most $\mathfrak{c}$](weight-at-most-c.md), and is not a [P-space](p-space.md).

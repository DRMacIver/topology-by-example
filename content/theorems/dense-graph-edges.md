---
name: Open edges of a graph on a dense set
kind: transfer
operator: dense-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.weakly-locally-compact]
  - [~arg1.t1, ~result.totally-path-disconnected]
  - [~arg1.t1, result.second-category]
status: lean
lean: TopologyByExample.DenseGraph.secondCategory
lean_proof: "⟨fun _ ↦ TopologyByExample.DenseGraph.not_weaklyLocallyCompact, fun _ ↦ TopologyByExample.DenseGraph.not_totallyPathDisconnected, fun _ ↦ TopologyByExample.DenseGraph.secondCategory⟩"
---
## Statement

For a nontrivial $T_1$ space $X$ the [graph on a dense set](../operators/dense-graph.md) in $X$ has a nonconstant path
and is of second category. It fails to be weakly locally compact.

## Proof

The dense set contains distinct points $a,b$. Any open edge from $a$ to $b$
is a copy of the real line. In every neighbourhood of $a$, choose one fixed
coordinate sufficiently far down the initial tail on each parallel edge to
$b$. The resulting infinite discrete set is closed. At any vertex take a
tube omitting at least one of the two ends and with cutoff larger than the
absolute value of the chosen coordinate. Thus $a$ has no compact neighbourhood.
$\blacksquare$

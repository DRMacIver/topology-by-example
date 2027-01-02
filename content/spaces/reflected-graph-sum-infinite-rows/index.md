---
name: Sum of uniquely homogeneous graphs with all finite numbers of reflected coordinates
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SharpGraphs.ReflectedGraphSum ℕ"
  module: TopologyByExample.Spaces.SharpGraphs.GraphSums
forms:
  subject: the sum of the uniquely homogeneous graphs with all finite numbers of reflected coordinates
---
## Definition

For $n\in\mathbb N$ let $R_n$ be the [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over the field $F$ with three elements with $n$ reflected coordinates.
More precisely, take $J=\{1,\dots,n\}$, a set $D$ with one element and $L=\mathbb N$. The space $X$ is the disjoint sum of the spaces $R_n$ for $n\in\mathbb N$.

## Description

Each $R_n$ is [connected](../../theorems/transversal-graph-no-cut-points.md), [separable](../../families/quadratic-transversal-graphs/values/separable.md) and [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md). The number $n$ can be
recovered from the homeomorphism group of $R_n$. So [every homeomorphism of $X$ preserves the summands](results/homeomorphisms.md). The homeomorphism group of $X$ is a
[torsion group](torsion-homeomorphism-group.md) and [not abelian](abelian-homeomorphism-group.md). With the compact-open topology it is
[not a topological group](compact-open-homeo-group.md). The orbits are the summands, so they are [open](open-orbits.md), and there are [infinitely many](finitely-many-orbits.md).

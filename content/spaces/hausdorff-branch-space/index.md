---
name: The Hausdorff branch space over ω₁
construction: base
lean:
  type: TopologyByExample.HausdorffBranchSpace
  module: TopologyByExample.Spaces.HausdorffBranchSpace
forms:
  subject: the Hausdorff branch space over ω₁
---
## Definition

Fix an injection $c$ of the countable ordinals into the Cantor set $\{0,1\}^{\mathbb{N}}$, and for a countable ordinal $a$ let $b_k(a)$ be the binary string of length $k$ that is an initial segment of $c(a)$. The points of the space are the finite binary strings (the *nodes*) together with the countable ordinals.

A set $O$ is open if every ordinal $a \in O$ satisfies the following two conditions: there is $m$ such that every ordinal $b \le a$ whose code $c(b)$ agrees with $c(a)$ in the first $m$ places lies in $O$, and $b_k(a) \in O$ for all sufficiently large $k$. These conditions are preserved by finite intersections (take the larger $m$) and arbitrary unions, so they define a topology.

For a finite binary string $s$, the *cylinder* $C_s$ consists of the ordinals whose code extends $s$ and the nodes that extend $s$.

## Description

This is a variant of [the branch space over ω₁](../branch-space/index.md) in which a neighbourhood of an ordinal contains only those smaller ordinals whose code agrees with its own on an initial segment. Every set open in the branch space is open here, so the identity map onto the branch space is continuous. The cylinders are clopen, which makes the space [totally separated](totally-separated.md). Like the branch space it is [semiregular](semiregular.md) and [hereditarily separable](hereditarily-separable.md) but [not Lindelöf](lindelof.md), and so [not metacompact](metacompact.md).

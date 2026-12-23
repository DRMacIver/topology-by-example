---
name: The branch space over ω₁
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "(isEmpty_or_nonempty _).resolve_left fun _ ↦ TopologyByExample.BranchSpace.not_t1Space inferInstance"}
lean:
  type: TopologyByExample.BranchSpace
  module: TopologyByExample.Spaces.BranchSpace
forms:
  subject: the branch space over ω₁
---
## Definition

Fix an injection $c$ of the countable ordinals into the Cantor set $\{0,1\}^{\mathbb{N}}$. For a countable ordinal $a$ and $k \in \mathbb{N}$ let $b_k(a)$ be the binary string of length $k$ that is an initial segment of $c(a)$.

The points of the space are the finite binary strings (the *nodes*) together with the countable ordinals. A set $O$ is open if every ordinal $a \in O$ satisfies the following two conditions: every ordinal below $a$ lies in $O$, and $b_k(a) \in O$ for all sufficiently large $k$.

## Description

Every node is an isolated point, and the ordinals carry the topology of initial segments, with the nodes along the branch of $a$ converging to $a$. The space is [T₀](t0.md) but [not T₁](t1.md), and it is [semiregular](semiregular.md): around each ordinal the tails of the branches of the smaller ordinals can be chosen so thin that no other branch eventually runs inside them. It is [hereditarily separable](hereditarily-separable.md) but [not Lindelöf](lindelof.md), and so [not metacompact](metacompact.md).

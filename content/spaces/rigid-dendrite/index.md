---
name: Rigid compact dendrite
aliases:
- dense-branching rigid dendrite
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.RigidDendrite.nontrivial
  lean_proof: (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
- condition: nontrivial
  status: lean
  lean: TopologyByExample.RigidDendrite.nontrivial
lean:
  type: TopologyByExample.RigidDendrite
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the rigid compact dendrite
---
## Definition

Construct a rooted tree of intervals embedded as a closed subset of the Hilbert cube $[0, 1]^{\mathbb{N}}$ with decaying edge lengths $2^{-e}$ ($e \in \mathbb{N}$). Start with the spine edge $e = 0$ of length $1$. Enumerate all pairs $(p, m) \in \mathbb{N} \times \mathbb{N}$ via a pairing index $k$, where $p$ is a previously built edge and $m$ indexes the $m$-th dyadic rational $d_m \in (0, 1)$; at position $d_m \cdot 2^{-p}$ along edge $p$, attach $k + 1$ new orthogonal child edges of decreasing lengths along fresh coordinates. The space $X \subseteq [0, 1]^{\mathbb{N}}$ consists of all points satisfying the closed tree-consistency relations: every coordinate $x_e$ lies in $[0, 2^{-e}]$, any positive coordinate $x_e > 0$ forces the parent coordinate to equal its attachment point, and sibling edges attached at the same branch point cannot simultaneously be positive.

## Description

The rigid compact dendrite is a compact, connected, locally connected, contractible one-dimensional Polish space with the [fixed-point property](../../properties/fixed-point-property.md) whose only autohomeomorphism is the identity. Each scheduled branch point $b_k$ disconnects the space into exactly $k + 3$ connected components, whereas every non-branch point disconnects it into at most two; hence every autohomeomorphism fixes every $b_k$, and density of $\{b_k : k \in \mathbb{N}\}$ forces every autohomeomorphism to be the identity.

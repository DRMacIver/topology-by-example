---
name: "Rigid modification of the rational sequence space"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RigidRationalSequence.Space"
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle07
forms:
  subject: "the rigid modification of the rational sequence space"
---
## Definition

Let $T$ be the [rigid tree layer](../rigid-tree-layer/index.md), and partition $T$ into countably
many clopen sets $T_q$, one for each rational $q$. Let $P$ be the set of irrational numbers. The
underlying set is $T \cup P$, and $\pi \colon T \cup P \to \mathbb{R}$ sends each point of $T_q$ to
$q$ and fixes each irrational. A set $U$ is open when $U \cap T$ is open in $T$ and every irrational
$a \in U$ has a neighbourhood $V$ in the [rational sequence topology](../rational-sequence-topology/index.md)
with $\pi^{-1}(V) \subseteq U$. In other words, each isolated rational of the rational sequence
topology is replaced by a clopen piece of the rigid tree layer.

## Description

The tree $T$ is a dense open subspace, and it is exactly the set of points at which every convergent
sequence is eventually constant; so every homeomorphism preserves $T$, and the rigidity of the tree
forces it to be the identity. The space is [rigid](rigid.md),
[zero-dimensional](zero-dimensional.md) and [separable](separable.md), of
[cardinality $\mathfrak{c}$](cardinality-c.md). Choosing one point over each rational gives a closed
copy of the rational sequence topology, so the space is [not normal](normal.md).

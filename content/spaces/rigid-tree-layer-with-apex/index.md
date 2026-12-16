---
name: Rigid tree layer with an apex
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidTreeExtensions.SplitTree
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle05
forms:
  subject: the rigid tree layer with an apex
---
## Definition

Let $T$ be the [rigid tree layer](../rigid-tree-layer/index.md), with root the empty word $r$. The underlying set is $T \cup \{a\}$ for a new point $a$. A set $U$ is open when $U \cap T$ is open in $T$ and, if $a \in U$, then $U$ contains every point of $T$ other than $r$.

## Description

Every neighbourhood of $a$ is dense, so the space is connected, and removing $a$ leaves the totally disconnected space $T$: the point $a$ is a [dispersion point](has-dispersion-point.md). Every self-homeomorphism fixes $a$ and restricts to a self-homeomorphism of $T$, so the space is [rigid](rigid.md). The points $a$ and $r$ have no disjoint neighbourhoods, so the space is [not normal](normal.md), and it is [not path-connected](path-connected.md).

---
name: Rigid tree layer
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.RigidTreeLayer.X
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle05
forms:
  subject: the rigid tree layer
---
## Definition

Let $T$ be the set of finite words over a countably infinite alphabet $D$, and assign to each
word $x$ a free ultrafilter $u_x$ on $D$, chosen as in one tree of the
[Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md). A set $U \subseteq T$ is
open when, for every $x \in U$, the set of letters $d$ with $xd \in U$ belongs to $u_x$.
Equivalently, $T$ carries the subspace topology of one tree of that space.

## Description

This countable space is [zero-dimensional](zero-dimensional.md),
[totally separated](totally-separated.md), [extremally disconnected](extremally-disconnected.md)
and [rigid](rigid.md). Its only convergent sequences are eventually constant, its only compact
subsets are finite, and it has no isolated points, so it is meagre in itself.

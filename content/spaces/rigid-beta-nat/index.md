---
name: Rigid extension of βℕ
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidBetaNat.instNonempty
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidBetaNat.instNontrivial
lean:
  type: TopologyByExample.RigidBetaNat
  module: TopologyByExample.Spaces.CuratedPruningPass3Spaces
forms:
  subject: the rigid extension of $\beta\mathbb{N}$
---
## Definition

Take the Stone–Čech compactification $\beta\mathbb{N}$ of the discrete natural numbers and, at each principal ultrafilter $n \in \mathbb{N}$, attach a finite upper-set chain $\{0, 1, \dots, n\}$ with bottom element identified with $n$. A set $U$ is open if its intersection with $\beta\mathbb{N}$ is open in $\beta\mathbb{N}$ and its intersection with each attached chain $\{0, \dots, n\}$ is upward closed.

## Description

This [$T_0$](t0.md), non-[$T_1$](t1.md), [disconnected](connected.md) space is [rigid](rigid.md) and [contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md).

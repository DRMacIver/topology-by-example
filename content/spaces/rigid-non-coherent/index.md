---
name: Rigid non-coherent upper-set extension
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidNonCoherent.instNonempty
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidNonCoherent.instNontrivial
lean:
  type: TopologyByExample.RigidNonCoherent
  module: TopologyByExample.Spaces.CuratedPruningPass2Spaces
forms:
  subject: the rigid non-coherent upper-set extension
---
## Definition

Take the disjoint union $Y = \bigsqcup_{n \in \mathbb{N}} \{0, \dots, n\}$ of finite upper-set chains, and adjoin two limit points $\infty_1, \infty_2$. A set $U$ is open if $U \cap Y$ is open in $Y$, $\infty_1 \in U$ implies $U$ contains all fibers $n \ge N$ for some $N$, and $\infty_2 \in U$ implies $U$ contains all even fibers $2n \ge N$ for some $N$.

## Description

This [$T_0$](t0.md) space is [rigid](rigid.md) and not [coherent](coherent.md).

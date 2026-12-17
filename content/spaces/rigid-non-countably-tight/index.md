---
name: Rigid non-countably-tight upper-set Lindelöfication
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidNonCountablyTight.instNonempty
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidNonCountablyTight.instNontrivial
lean:
  type: TopologyByExample.RigidNonCountablyTight
  module: TopologyByExample.Spaces.CuratedPruningPass2Spaces
forms:
  subject: the rigid non-countably-tight upper-set Lindelöfication
---
## Definition

Take the disjoint union $Y = \bigsqcup_{\alpha < \omega_1} \{\beta \le \alpha\}$ of initial upper-set chains over $\omega_1$, and adjoin a point $\infty$ whose open neighbourhoods are sets $U \ni \infty$ such that $U \cap Y$ is open in $Y$ and $U$ contains all but countably many fibers.

## Description

This [$T_0$](t0.md), non-[Alexandrov](alexandrov.md) space is [rigid](rigid.md) and does not have [countable tightness](countable-tightness.md).

---
name: Cone of finite sets over Novák's ultrafilters with levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakCones.NovakFinCone
  module: TopologyByExample.Spaces.NovakCones
forms:
  subject: the cone of finite sets over Novák's ultrafilters with levels
---
## Definition

Let $E$ be the space of [Novák's ultrafilters with levels](../novak-level-space/index.md) and fix a point $e\in E$. The space is the subspace
$$
C=\{\{x\}:x\in E\}\cup\{\{x,e\}:x\in E\}
$$
of the [nonempty finite upper Vietoris hyperspace](../../operators/finite-upper.md) $H(E)$. So the sets $C\cap\Box U=\{A\in C:A\subseteq U\}$ with $U\subseteq E$ open form a base for the topology.

## Description

The space is [countably compact](countably-compact.md), and [its compact subsets are finite](anticompact.md). Every neighbourhood of $\{x,e\}$ contains $\{x\}$ and $\{e\}$, and therefore the space is [strongly connected](strongly-connected.md). It is [not a Baire space](baire.md).

---
name: One- and two-point sets of ultrafilters with levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakSuffixLevels.Twos
  module: TopologyByExample.Spaces.NovakSuffixLevels
forms:
  subject: the space of one- and two-point sets of ultrafilters with levels
---
## Definition

Let $E$ be the space of [ultrafilters with finite sequences as levels](../novak-suffix-level-space/index.md). The space is the subspace
$$
X=\{\{x,y\}:x,y\in E\}
$$
of the [nonempty finite upper Vietoris hyperspace](../../operators/finite-upper.md) $H(E)$, where $x=y$ is allowed. So the sets $X\cap\Box U=\{A\in X:A\subseteq U\}$ with $U\subseteq E$ open form a base for the topology.

## Description

The space is an image of the square of $E$, so it is [countably compact](countably-compact.md). [Its compact subsets are finite](anticompact.md). It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md), and it is [not a Baire space](baire.md).

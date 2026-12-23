---
name: Finite upper Vietoris hyperspace of the free ultrafilter topology
construction:
  operator: finite-upper
  args: [free-ultrafilter-topology]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterFiniteSubsets.Example
  module: TopologyByExample.Spaces.UltrafilterFiniteSubsets
forms:
  subject: the finite upper Vietoris hyperspace of the free ultrafilter topology
---
## Definition

Let $E=\mathbb N$ with a [free ultrafilter topology](../free-ultrafilter-topology/index.md): the nonempty open sets are the members of a fixed free ultrafilter on $\mathbb N$. The space is the [nonempty finite upper Vietoris hyperspace](../../operators/finite-upper.md) $H(E)$. Its points are the nonempty finite subsets of $\mathbb N$, and the sets
$$
\Box U=\{A\in H(E):A\subseteq U\}
$$
with $U\subseteq E$ open form a base for the topology.

## Description

The space is [countable](../../theorems/finite-upper-basis.md), [ultraconnected](../../theorems/finite-upper-connectedness.md) and [locally contractible](../../theorems/finite-upper-locally-contractible.md). The compact subsets of $E$ [are finite](../free-ultrafilter-topology/anticompact.md), and [the same holds for the hyperspace](../../theorems/finite-upper-anticompact.md). The space $E$ is countable and [T₁](../free-ultrafilter-topology/t1.md), and it has no isolated points, since a free ultrafilter contains no finite set. Since [nonempty locally countable Baire T₁ spaces have an isolated point](../../theorems/baire-locally-countable-t1-implies-isolated-point.md), $E$ is not a Baire space, and [neither is the hyperspace](../../theorems/finite-upper-baire.md).

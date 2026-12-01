---
name: 'Join of the cofinite and modified right ray topologies on $\omega_1+1$'
aliases: ['cofinite modified right ray topology']
cross_ids:
  pi-base: S000211
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteRightRayOmegaOnePlusOne
  module: TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
forms:
  subject: 'the join of the cofinite and modified right ray topologies on $\omega_1+1$'
references:
  - {source: pi-base, locator: S000211}
---
## Definition

Let $X=[0,\omega_1]$, where $\omega_1$ is the first uncountable ordinal. A base for the topology consists of the sets $[\alpha,\omega_1]\setminus F$, where $\alpha<\omega_1$ and $F$ is any finite subset of $X$. The initial point of each generating ray is a countable ordinal. The endpoint $\omega_1$ may belong to $F$.

## Description

Every nonempty open set [contains a tail of countable ordinals](results/open-tails.md). This makes the space [hyperconnected](hyperconnected.md) and [Baire](baire.md). Although [every subset is compact](results/compact-subsets.md), the space is [not sequential](sequential.md). A continuous map from a separable space has [countable image](results/separable-images.md), so [every path is constant](totally-path-disconnected.md).

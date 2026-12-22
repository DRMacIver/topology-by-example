---
name: 'Noetherian space of a maximal almost disjoint family'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NoetherianMAD.Space
  module: TopologyByExample.Spaces.NoetherianMAD
forms:
  subject: 'the Noetherian space of a maximal almost disjoint family'
---
## Definition

Fix an infinite maximal almost disjoint family $\mathcal A$ of infinite subsets of the natural numbers. On $\mathbb N\cup\{p\}$ take as a closed subbasis the singletons and the members of $\mathcal A$. Thus any two distinct members of $\mathcal A$ intersect in only finitely many points, and every infinite subset of $\mathbb N$ meets some member in infinitely many points.

## Description

Every subset is [compact](noetherian.md), but the natural numbers are [sequentially closed without being closed](sequential.md).

---
name: The Prüfer half-plane with spikes at irrational coordinates
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PruferIrrationalSpikes.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.PruferIrrationalSpikes.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PruferIrrationalSpikes.nontrivial}
lean:
  type: TopologyByExample.PruferIrrationalSpikes.Space
  module: TopologyByExample.Spaces.PruferIrrationalSpikes
forms:
  subject: the Prüfer half-plane with spikes at irrational coordinates
---
## Definition

In the [Prüfer half-plane](../prufer-half-plane/index.md) $P$,
write $[a,u]$ for the boundary point corresponding to approach in
direction $(u,1)$ from $(a,0)$. Take
$$
D=\{[a,0]:a\in\mathbb R\setminus\mathbb Q\}.
$$
In $P\times\mathbb R$ use the subspace
$$
(P\times\{0\})\cup(D\times\mathbb R).
$$
Thus each point of $D$ lies on an extra real line transverse to the
base.

## Description

The space is [locally compact](locally-compact.md) and
[path connected](path-connected.md). Collapsing the base to a point
and mapping each extra line to a distinct line through that point
gives a [plane image that fails the Menger property](projectively-menger.md).

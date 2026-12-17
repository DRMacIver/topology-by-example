---
name: Comb of sine continuum networks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.NetworkAttachment.Comb
  module: TopologyByExample.Spaces.NetworkAttachment
forms:
  subject: the comb of sine continuum networks
---
## Definition

Choose a point $o$ in the [sine continuum network](../sine-continuum-network/index.md)
and a sequence $a_n$ converging to $o$ with $a_n\ne o$ for every $n$.
Use this network as a spine. For each $n$, attach another copy by
identifying its origin $o$ with $a_n$ in the spine. Give the union the
final topology. A set is open exactly when its inverse image in each copy is open.

## Description

The comb is [sequential](sequential.md) but
[fails the Fréchet–Urysohn property](frechet-urysohn.md). It is
[locally connected](locally-connected.md) and
[every path is constant](totally-path-disconnected.md).

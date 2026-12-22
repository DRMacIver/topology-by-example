---
name: Bouquet of sine continuum networks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.NetworkAttachment.Bouquet
  module: TopologyByExample.Spaces.NetworkAttachment
forms:
  subject: the bouquet of sine continuum networks
---
## Definition

Choose a point $o$ in the [sine continuum network](../sine-continuum-network/index.md).
Identify the origins $o$ of countably many copies with the origin of
this central network. Give the union the
final topology. A set is open exactly when its inverse image in each copy is open.

## Description

The bouquet is [Fréchet–Urysohn](frechet-urysohn.md) but
[not first countable](first-countable.md). It is
[locally connected](locally-connected.md) and
[every path is constant](totally-path-disconnected.md).

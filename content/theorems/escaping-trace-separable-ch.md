---
name: 'Embedding separable complete Moore spaces under CH'
kind: general
concerns:
  properties: [moore-space, separable]
axioms: [ch]
status: lean
lean: TopologyByExample.EscapingTraces.separable_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every [separable](../properties/separable.md)
[Moore space](../properties/moore-space.md) admitting a
[complete development](escaping-trace-ultrafilter.md) embeds as
a closed subspace of a Moore space in which all discrete indexed
families of nonempty open sets are finite.

## Proof

The given space is regular and separable, so its
[weight is at most the continuum](separable-regular-implies-weight-at-most-c.md).
Apply the [pseudocompact Moore extension theorem](escaping-trace-moore-ch.md).
A discrete family is locally finite, since every point has a
neighbourhood meeting at most one of its members. $\blacksquare$

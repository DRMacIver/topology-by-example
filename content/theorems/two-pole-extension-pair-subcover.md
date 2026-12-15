---
name: Open covers of a two-pole extension have subcovers of size at most two
kind: general
concerns:
  operators: [two-pole-extension]
  properties: [compact, dim-at-most-one]
status: lean
lean: TopologyByExample.TwoPoleExtension.pair_subcover
---
## Statement

Every open cover of a [two-pole extension](../operators/two-pole-extension.md)
has a subcover of at most two members.

## Proof

For each pole choose a cover member containing it. Each chosen member
contains all the original points, so together they cover the space.
$\blacksquare$

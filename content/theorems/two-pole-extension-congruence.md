---
name: Homeomorphisms extend to two-pole extensions
kind: general
concerns:
  operators: [two-pole-extension]
status: lean
lean: TopologyByExample.TwoPoleExtension.congr
---
## Statement

A homeomorphism $X\to Y$ extends to a homeomorphism of their
[two-pole extensions](../operators/two-pole-extension.md).

## Proof

Match the two poles of one extension with the two poles of the other.
The resulting bijection preserves the original open sets in both
directions and matches the three additional open sets of each space.
$\blacksquare$

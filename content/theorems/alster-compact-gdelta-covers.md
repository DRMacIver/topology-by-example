---
name: Testing the Alster property with covers of compact sets
kind: general
concerns: {properties: [alster]}
status: lean
lean: TopologyByExample.Alster.iff_compact_cover
---
## Statement

In an [Alster](../properties/alster.md) space every family of $G_\delta$ sets containing each compact
set in a single member has a countable subfamily covering the space.
This condition also implies the Alster property.

## Proof

A single member is a finite selection, which proves the first assertion.
Conversely, given a family in the definition of the Alster property, take
all finite unions of its members. These are $G_\delta$ sets by distribution
of finite unions over countable intersections, and each compact set lies
inside one. A countable subcover by finite unions supplies a countable
subcover by the original members. $\blacksquare$

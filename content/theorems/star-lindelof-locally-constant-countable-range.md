---
name: Locally constant maps on star-Lindelöf spaces
kind: general
concerns: {properties: [star-lindelof, functionally-countable]}
status: lean
lean: TopologyByExample.StarCover.StarLindelof.countable_range
---
## Statement

Every locally constant map on a
[star-Lindelöf](../properties/star-lindelof.md) space has
countable range.

## Proof

The fibres form an open partition of the domain. The star of any
union of fibres with respect to this cover is the union itself.
Hence countably many fibres cover the domain, so there are only
countably many nonempty fibres. $\blacksquare$

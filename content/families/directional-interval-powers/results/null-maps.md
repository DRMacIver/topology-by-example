---
name: 'Maps from second countable metrizable spaces'
status: lean
lean: TopologyByExample.DirectionalInterval.null_of_box
order: 11
---
## Statement

Every continuous map from a second countable metrizable space into
a space homeomorphic to a product of blocks is nullhomotopic.

## Proof

Apply the [contraction of maps into a block](contracting-maps.md)
to each coordinate. The product of the homotopies, using a common
time parameter, is continuous by the product topology and ends at
a constant map. Transport it back along the homeomorphism. $\blacksquare$

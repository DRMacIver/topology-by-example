---
name: 'σ-locally finite $k$-networks in countable products'
kind: general
concerns: {properties: [sigma-locally-finite-k-network]}
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.pi
---
## Statement

A countable product of spaces with
[σ-locally finite $k$-networks](../properties/sigma-locally-finite-k-network.md)
has a σ-locally finite $k$-network.

## Proof

Take a σ-locally finite $k$-network in each factor. The
[cylinder construction](countable-product-sigma-locally-finite-networks.md)
gives a σ-locally finite family in the product. Each compact
set meets only finitely many members of each locally finite
family, by covering it with finitely many neighbourhoods
witnessing local finiteness. Thus it meets only countably many
cylinders.

Now apply the [sequence test](k-network-sequence-tail-test.md).
For a sequence converging to a point of a basic open set,
cover a tail in each restricted coordinate by finitely many
network members inside the given restriction, as in the
[countable case](countable-product-countable-k-networks.md).
All combinations give finitely many cylinders covering a
common tail inside the open set. $\blacksquare$

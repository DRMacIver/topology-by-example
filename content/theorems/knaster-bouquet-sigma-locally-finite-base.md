---
name: 'σ-locally finite bases of Knaster–Kuratowski bouquets'
kind: transfer
operator: knaster-bouquet
rule: iff-all
property: sigma-locally-finite-base
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.sigma_base_iff
---
## Statement

A [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
has a [σ-locally finite base](../properties/sigma-locally-finite-base.md)
if and only if its index space does.

## Proof

Restricting a σ-locally finite base to the
[embedded index space](knaster-bouquet-closed-base.md) proves one direction.
For the converse use the [base of the bouquet](knaster-bouquet-weight.md)
with two refinements. Use the [petal bases bounded away from both ends](knaster-bouquet-sigma-locally-finite-pi-base.md),
and choose all collar radii at most one third of the distance from
foot to apex.

The petal bases already come in countably many locally finite
families. Use a singleton family for each apex ball. Group the
collars by fixed radius and by locally finite family in the index
base. A small apex ball misses all the collars. At a base point or
a point of a petal, take a neighbourhood of the corresponding index
meeting only finitely many members of the given family. The open
strip of all base points and petals over that neighbourhood meets
only the corresponding finitely many collars. $\blacksquare$

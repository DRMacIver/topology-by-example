---
name: 'A σ-locally finite π-base for every Knaster–Kuratowski bouquet'
kind: transfer
operator: knaster-bouquet
clauses:
  - [result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.sigma_pi
---
## Statement

Every [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

The bouquet over the empty space is a singleton. Otherwise take a
countable base of the doubly punctured fan. Keep those nonempty
members that are a positive distance from both apex and foot.
These still form a base, since each point has a neighbourhood
bounded away from both deleted points.

For each retained set, its copies over all indices form a locally
finite family. A sufficiently small apex ball or base collar avoids
the family, and each open petal meets only its own copy. The
[open petals have dense union](knaster-bouquet-petal-closure.md),
so the combined family is a $\pi$-base. $\blacksquare$

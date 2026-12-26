---
name: Closed subspaces of normal functionally countable spaces
kind: general
concerns: {properties: [functionally-countable, normal]}
status: lean
lean: TopologyByExample.FunctionallyCountable.closed
---
## Statement

Every closed subspace of a [normal](../properties/normal.md)
[functionally countable](../properties/functionally-countable.md) space is functionally countable.

## Proof

By the Tietze extension theorem, any continuous real function on
the closed subspace extends to a continuous real function on the
ambient space. The extension has countable range. $\blacksquare$

---
name: 'Countably many membership patterns for countably many opens'
kind: general
concerns:
  properties: [countable-chain-condition, functionally-countable]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.patterns
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. In a space with the countable
chain condition and only countable nowhere dense sets, any countable
family of open sets realizes just countably many membership patterns.

## Proof

Map each point to the sequence of bits recording its membership
in the open sets. The map to the countable product of discrete
two-point spaces is continuous off the union of their boundaries.
Each boundary is nowhere dense and hence countable. The
[values at points of continuity](martin-ccc-continuity-values.md)
are countable too. $\blacksquare$

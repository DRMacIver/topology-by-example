---
name: Every finite discrete space has the cofinite topology
kind: implication
hypotheses:
- discrete
- finite
conclusion: has-cofinite-topology
status: lean
lean: TopologyByExample.HasCofiniteTopology.of_finite_discrete
cross_ids:
  pi-base:
  - T000782
---
## Statement

Every finite discrete space has the cofinite topology.

## Proof

All subsets are open and all have finite complement. $\blacksquare$

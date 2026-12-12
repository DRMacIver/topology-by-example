---
name: Every infinite space with the cofinite topology is hyperconnected
kind: implication
hypotheses:
- has-cofinite-topology
- ~finite
conclusion: hyperconnected
status: lean
lean: TopologyByExample.HasCofiniteTopology.hyperconnected
cross_ids:
  pi-base:
  - T000783
---
## Statement

Every infinite space with the cofinite topology is hyperconnected.

## Proof

The complement of the intersection of two nonempty open sets is a union of two finite sets, so cannot exhaust the space. $\blacksquare$

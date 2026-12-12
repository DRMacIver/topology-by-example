---
name: Every space with the cofinite topology is Noetherian
kind: implication
hypotheses:
- has-cofinite-topology
conclusion: noetherian
status: lean
lean: TopologyByExample.HasCofiniteTopology.noetherian
cross_ids:
  pi-base:
  - T000795
---
## Statement

Every space with the cofinite topology is Noetherian.

## Proof

Once an ascending chain of open sets reaches a nonempty set, each strict increase removes at least one point from its finite complement. The chain must stabilise. $\blacksquare$

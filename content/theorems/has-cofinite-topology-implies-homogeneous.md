---
name: Every space with the cofinite topology is homogeneous
kind: implication
hypotheses:
- has-cofinite-topology
conclusion: homogeneous
status: lean
lean: TopologyByExample.HasCofiniteTopology.homogeneous
cross_ids:
  pi-base:
  - T000780
---
## Statement

Every space with the cofinite topology is homogeneous.

## Proof

Interchanging two points preserves finiteness of complements and therefore defines a homeomorphism. $\blacksquare$

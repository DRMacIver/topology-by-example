---
name: Every space with the cofinite topology is Toronto
kind: implication
hypotheses:
- has-cofinite-topology
conclusion: toronto
status: lean
lean: TopologyByExample.HasCofiniteTopology.toronto
cross_ids:
  pi-base:
  - T000816
---
## Statement

Every space with the cofinite topology is Toronto.

## Proof

The trace of a cofinite set on a subspace $Y$ is cofinite in $Y$. Conversely, for a finite subset $F\subseteq Y$, the set $Y\setminus F$ is the trace of $X\setminus F$. The subspace therefore carries the cofinite topology, so any bijection onto it is a homeomorphism. $\blacksquare$

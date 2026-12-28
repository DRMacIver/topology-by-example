---
name: Infinite cardinalities after adjoining two isolated points
kind: transfer
operator: two-open-points
clauses:
  - [~arg1.countably-infinite, result.countably-infinite]
  - [~arg1.cardinality-aleph-one, result.cardinality-aleph-one]
  - [~arg1.cardinality-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
status: lean
lean: TopologyByExample.TwoOpenPoints.cardinality
lean_proof: >-
  ⟨TopologyByExample.TwoOpenPoints.cardinality le_rfl,
  TopologyByExample.TwoOpenPoints.cardinality Cardinal.aleph0_lt_aleph_one.le,
  TopologyByExample.TwoOpenPoints.cardinality Cardinal.aleph0_le_continuum,
  TopologyByExample.TwoOpenPoints.two_continuum⟩
---
## Statement

For every infinite space $X$, the
[extension by two isolated points](../operators/two-open-points.md)
has cardinality $|X|$. In particular, this holds for cardinalities
$\aleph_0$, $\aleph_1$, $\mathfrak c$ and $2^{\mathfrak c}$.

## Proof

The cardinality is $|X|+2=|X|$ for infinite $X$. $\blacksquare$

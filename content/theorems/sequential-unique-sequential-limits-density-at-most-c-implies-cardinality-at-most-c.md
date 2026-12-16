---
name: Sequential spaces with unique limits and small density
kind: implication
hypotheses: [sequential, unique-sequential-limits, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.PiBounds.sequential
cross_ids:
  pi-base: [T000404]
---
## Statement

In a [sequential](../properties/sequential.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md),
[density at most the continuum](../properties/density-at-most-c.md)
implies [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Start with a dense set of size at most $\mathfrak c$. At each successor
stage adjoin the limits of all convergent sequences from the current set,
taking unions at limits. Each sequence contributes at most one point.
Since $\mathfrak c^{\aleph_0}=\mathfrak c$, the size remains at most
$\mathfrak c$ through stage $\omega_1$. Every sequence in the resulting
set already occurs at some countable stage, so the set is sequentially
closed. It is therefore closed and dense, hence the whole space. $\blacksquare$

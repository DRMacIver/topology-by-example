---
name: Homotopy units from closed points of pseudonormal Alexandrov spaces
kind: implication
hypotheses: [alexandrov, pseudonormal, has-closed-point]
conclusion: h-space
status: lean
lean: TopologyByExample.admitsHSpace_of_alexandrov_pseudonormal_closedPoint
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Alexandrov](../properties/alexandrov.md) space with a
[closed point](../properties/has-closed-point.md) admits
an [H-space structure](../properties/h-space.md).

## Proof

Let $e$ be a closed point and $U$ its least open neighbourhood.
Pseudonormality gives disjoint open neighbourhoods of $\{e\}$ and
$X\setminus U$. The first contains $U$, so the second equals
$X\setminus U$. Thus $e$ is a
[focal point of a clopen subspace](clopen-focal-point-implies-h-space.md).
$\blacksquare$

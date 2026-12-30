---
name: 'Homeomorphisms supported on compact subsets for finite row complements'
kind: general
concerns:
  properties: [compact, strongly-2-homogeneous, strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.FiniteRows.Rows.perm_apply
---
## Statement

Let $X$ have the [topology of finite row complements](finite-row-complements.md).
Every permutation of $X$ which fixes the complement of a
[compact](../properties/compact.md) set pointwise is a homeomorphism.

## Proof

Suppose the permutation fixes all points outside $K$, where $K$ is
compact. It permutes $K$. For any proper closed $C$, the
[compactness criterion](finite-row-complements.md) shows that
$K\cap C$ is finite. The preimage of $C$ thus lies in $C$ together
with a finite set, so it meets only finitely many rows and is closed.
The inverse fixes the same complement and is continuous by the same
argument. $\blacksquare$

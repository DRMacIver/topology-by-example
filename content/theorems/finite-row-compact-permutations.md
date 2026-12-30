---
name: Permutations supported on compact sets are homeomorphisms for finite row complements
kind: general
concerns:
  properties: [compact, strongly-2-homogeneous, strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.FiniteRows.Rows.isHomeomorph_perm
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

In particular, interchanging two points and fixing all others is a
homeomorphism. If both points lie in an open set $U$, it fixes
$X\setminus U$, so $X$ is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
Given pairs $a\ne b$ and $c\ne d$, first interchange $a$ and $c$, and
let $z$ be the image of $b$. Then $z\ne c$, so interchanging $z$ and
$d$ fixes $c$. The composite sends $(a,b)$ to $(c,d)$, so $X$ is
[strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

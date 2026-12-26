---
name: Strong zero-dimensionality of F-spaces in the zero-set sense below $2^{\aleph_1}$
kind: general
status: lean
lean: TopologyByExample.ZeroSetFSpace.stronglyZeroDimensional_of_lt_power
concerns:
  properties: [zero-set-f-space, strongly-zero-dimensional]
---
## Statement

Every [F-space in the zero-set sense](../properties/zero-set-f-space.md)
of cardinality less than $2^{\aleph_1}$ is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Let $f,g\colon X\to\mathbb R$ be continuous with disjoint
[zero sets](../glossary/zero-and-cozero-sets.md). These zero sets lie in
the disjoint open sets
$$
U=\{x:|f(x)|<|g(x)|\},\qquad V=\{x:|g(x)|<|f(x)|\}
$$
respectively. The functions $\max(|g|-|f|,0)$ and $\max(|f|-|g|,0)$
show that $U$ and $V$ are cozero sets. A
[clopen separator for $U$ and $V$](zero-set-f-space-cozero-separation-below-power-aleph-one.md)
also separates the two zero sets. $\blacksquare$

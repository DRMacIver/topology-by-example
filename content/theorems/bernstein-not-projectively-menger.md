---
name: A failure of projective Menger selection
kind: general
concerns: {properties: [projectively-menger]}
status: lean
lean: TopologyByExample.RealBernstein.Hits.not_projectivelyMenger
---
## Statement

If $S\subseteq\mathbb R$ meets every uncountable closed set
and its complement is dense, $S$ is not
[projectively Menger](../properties/projectively-menger.md).

## Proof

There is a [continuous surjection](bernstein-baire-image.md) onto
$\mathbb N^{\mathbb N}$. This separable metrizable space is not Menger,
since otherwise [its base would be compact](countable-power-menger-implies-compact.md)
and $\mathbb N$ is infinite discrete. $\blacksquare$

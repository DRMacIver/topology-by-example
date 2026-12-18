---
name: Uniform-height cones preserve complete metrizability
kind: transfer
operator: uniform-cone
rule: all-implies
property: completely-metrizable
status: lean
lean: TopologyByExample.UniformCone.complete_of_base
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a [completely metrizable](../properties/completely-metrizable.md) space is completely metrizable.

## Proof

Use a complete metric on the base in the [cone metric](uniform-cone-metrizable.md). The heights of a Cauchy sequence are Cauchy. If they tend to zero, the sequence converges to the apex. Otherwise they are eventually bounded below by some $a>0$. On that tail, distances smaller than $a$ are product distances, so the sequence is Cauchy in the complete product $X\times[a,1]$ and converges there. $\blacksquare$

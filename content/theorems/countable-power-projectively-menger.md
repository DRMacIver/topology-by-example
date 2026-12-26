---
name: A projectively Menger countable power is pseudocompact
kind: transfer
operator: countable-power
clauses:
  - [~result.projectively-menger, arg1.pseudocompact]
  - [~result.projectively-menger, result.pseudocompact]
lean_proof: >-
  ⟨TopologyByExample.ProjectivelyMenger.pseudocompact_factor,
  TopologyByExample.ProjectivelyMenger.pseudocompact_power⟩
status: lean
lean: TopologyByExample.ProjectivelyMenger.pseudocompact_power
---
## Statement

If the [countable power](../operators/countable-power.md)
$X^{\mathbb N}$ is [projectively Menger](../properties/projectively-menger.md),
then both $X$ and $X^{\mathbb N}$ are [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $f:X\to\mathbb R$ be continuous with image $A$. Applying $f$
coordinatewise gives a continuous map onto $A^{\mathbb N}$. This is
a separable metrizable space, so it is Menger. A space with
[Menger countable power is compact](countable-power-menger-implies-compact.md),
so $A$ is compact and in particular bounded. This proves pseudocompactness
of $X$.

Pairing the coordinates identifies $(X^{\mathbb N})^{\mathbb N}$ with
$X^{\mathbb N}$. Thus $X^{\mathbb N}$ also has projectively Menger
countable power. The same argument gives its pseudocompactness.

Conversely, if the power is pseudocompact, it is
[projectively σ-compact](pseudocompact-implies-projectively-sigma-compact.md),
hence [projectively Hurewicz](projectively-sigma-compact-implies-projectively-hurewicz.md)
and [projectively Menger](projectively-hurewicz-implies-projectively-menger.md). $\blacksquare$

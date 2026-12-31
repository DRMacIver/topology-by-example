---
name: Countable tightness and π-character in R₁ spaces of pointwise countable type
kind: implication
hypotheses: [r1, countable-tightness, pointwise-countable-type]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.of_pointwise
---
## Statement

Every [$R_1$](../properties/r1.md) space of
[countable tightness](../properties/countable-tightness.md) and
[pointwise countable type](../properties/pointwise-countable-type.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Each point belongs to a compact set $K$ with a countable neighbourhood
base. The subspace $K$ is $R_1$ and has countable tightness, so the
[compact case](r1-compact-countable-tightness-implies-countable-pi-character.md)
gives it countable $\pi$-character. Now
[lift a local $\pi$-base from $K$](compact-lift-pi-character.md) at
the chosen point. $\blacksquare$

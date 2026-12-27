---
name: 'Selective pseudocompactness descends from countable powers'
kind: transfer
operator: countable-power
clauses:
  - [~result.selectively-pseudocompact, arg1.selectively-pseudocompact]
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.of_power
---
## Statement

If $X^{\mathbb N}$ is [selectively pseudocompact](../properties/selectively-pseudocompact.md),
then $X$ is selectively pseudocompact.

## Proof

A coordinate projection maps constant sequences to their values, so it
is a [continuous surjection](selectively-pseudocompact-dense-images.md). $\blacksquare$

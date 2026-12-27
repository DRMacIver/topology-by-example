---
name: 'Countable pracompactness descends from countable powers'
kind: transfer
operator: countable-power
clauses:
  - [~result.countably-pracompact, arg1.countably-pracompact]
status: lean
lean: TopologyByExample.CountablyPracompactSpace.of_power
---
## Statement

If $X^{\mathbb N}$ is [countably pracompact](../properties/countably-pracompact.md),
then $X$ is countably pracompact.

## Proof

A coordinate projection maps constant sequences to their values, so it
is a [continuous surjection](countably-pracompact-dense-images.md). $\blacksquare$

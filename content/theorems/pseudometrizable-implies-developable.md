---
name: 'Pseudometrizable spaces are developable'
kind: implication
hypotheses: [pseudometrizable]
conclusion: developable
status: lean
lean: TopologyByExample.Develop.of_pseudometrizable
---
## Statement

Every [pseudometrizable](../properties/pseudometrizable.md) space
is [developable](../properties/developable.md).

## Proof

For a compatible pseudometric take at stage $n$ the cover by all
open balls of radius $1/(n+1)$. By the triangle inequality the star
of $x$ lies in the ball of radius $2/(n+1)$ about $x$. These stars
therefore form a neighbourhood base at $x$. $\blacksquare$

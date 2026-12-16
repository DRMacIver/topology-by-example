---
name: 'Every pseudometrizable space is developable'
kind: implication
hypotheses: [pseudometrizable]
conclusion: developable
status: lean
lean: TopologyByExample.Develop.pseudometric
cross_ids:
  pi-base: [T000712]
---
## Statement

Every pseudometrizable space is developable.

## Proof

At level $n$ take all open balls of radius $1/(n+1)$ in a compatible
pseudometric. The triangle inequality puts the star of each $x$ inside
the ball of radius $2/(n+1)$ about $x$. These radii tend to zero. $\blacksquare$

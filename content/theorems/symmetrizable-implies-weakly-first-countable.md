---
name: 'Symmetrizable spaces are weakly first countable'
kind: implication
hypotheses: [symmetrizable]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.RadialMore.weak_symm
---
## Statement

Symmetrizable spaces are weakly first countable.

## Proof

Use the balls of radii $1/(n+1)$ for a compatible symmetric distance.
These decrease and suffice to test openness since every positive
radius exceeds some $1/(n+1)$. $\blacksquare$

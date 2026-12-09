---
name: 'Alexandrov spaces are $B$-spaces'
kind: implication
hypotheses: [alexandrov]
conclusion: b-space
status: lean
lean: TopologyByExample.bSpace_of_alexandrovDiscrete
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space is a [$B$-space](../properties/b-space.md).

## Proof

In an Alexandrov space, for every open set $U$ and every $x \in U$, the principal upper set $\uparrow x$ is the intersection of all open sets containing $x$, hence is open, contains $x$, and lies in $U$. $\blacksquare$

---
name: $B$-spaces are locally contractible
kind: implication
hypotheses: [b-space]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.local_of_bSpace
---
## Statement

Every [$B$-space](../properties/b-space.md) is
[locally contractible](../properties/locally-contractible.md).

## Proof

The open principal upper sets form a base. In such a set $\uparrow y$,
every relative neighbourhood of $y$ contains all of $\uparrow y$,
by the definition of the principal upper set. Thus $y$ is a focal point,
so [$\uparrow y$ is contractible](has-focal-point-implies-contractible.md). $\blacksquare$

---
name: '$B$-spaces have a basis of compact open sets'
kind: implication
hypotheses: [b-space]
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.prespectralSpace_of_bSpace
---
## Statement

Every [$B$-space](../properties/b-space.md) [has a basis of compact open sets](../properties/compact-open-basis.md).

## Proof

Every principal upper set $\uparrow y$ is compact, because any open cover of $\uparrow y$ has a single member containing $y$, which being upward-closed already contains $\uparrow y$. In a $B$-space, the open principal upper sets form a base, so the compact open sets form a base. $\blacksquare$

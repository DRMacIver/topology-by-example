---
name: Strongly zero-dimensional spaces with finitely generated total homology are pseudocompact
kind: implication
hypotheses: [strongly-zero-dimensional, finitely-generated-homology]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.FiniteComponentRange.pseudocompact_of_fg
---
## Statement

Strongly zero-dimensional spaces with finitely generated total homology are pseudocompact.

## Proof

In particular, $H_0(X;\mathbb{Z})$ is finitely generated.
Degree-zero homology is free on the path components, so there
are only finitely many of them.

If a continuous real function takes distinct values on a connected
set, the two corresponding fibres are disjoint zero sets. A clopen
separator would disconnect the set. Thus every such function is
constant on each connected component.

Consequently every continuous real function has finite image.
A finite subset of the real line is bounded above and below. $\blacksquare$

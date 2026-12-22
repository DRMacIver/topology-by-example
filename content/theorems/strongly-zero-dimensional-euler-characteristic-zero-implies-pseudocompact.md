---
name: Strongly zero-dimensional spaces with vanishing Euler characteristic are pseudocompact
kind: implication
hypotheses: [strongly-zero-dimensional, euler-characteristic-zero]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.FiniteComponentRange.pseudocompact_of_euler
---
## Statement

Strongly zero-dimensional spaces with vanishing Euler characteristic are pseudocompact.

## Proof

Vanishing Euler characteristic includes finite dimensionality of
$H_0(X;\mathbb{Q})$.
Degree-zero homology is free on the path components, so there
are only finitely many of them.

If a continuous real function takes distinct values on a connected
set, the two corresponding fibres are disjoint zero sets. A clopen
separator would disconnect the set. Thus every such function is
constant on each connected component.

Consequently every continuous real function has finite image.
A finite subset of the real line is bounded above and below. $\blacksquare$

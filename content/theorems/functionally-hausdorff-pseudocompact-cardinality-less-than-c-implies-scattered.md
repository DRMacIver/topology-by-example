---
name: Functionally Hausdorff pseudocompact spaces smaller than the continuum are scattered
kind: implication
hypotheses: [functionally-hausdorff, pseudocompact, cardinality-less-than-c]
conclusion: scattered
status: lean
lean: TopologyByExample.SmallPseudocompact.scattered
lean_proof: 'TopologyByExample.SmallPseudocompact.scattered h3'
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md)
[pseudocompact](../properties/pseudocompact.md) space with
[fewer than continuum many points](../properties/cardinality-less-than-c.md)
is [scattered](../properties/scattered.md).

## Proof

Let $R$ be the range of the canonical map $e$ from $X$ to its
Stone–Čech space. Functional Hausdorffness gives injectivity,
since continuous real functions separating pairs can be taken
bounded and then extend over the Stone–Čech space.
The subspace $R$ of a compact Hausdorff space is Tychonoff.
It is pseudocompact, since continuous real functions on $R$
pull back to bounded functions on $X$.
Hence it is [feebly compact](pseudocompact-locally-finite-open.md).
By the [binary splitting argument](feebly-compact-small-urysohn.md),
$R$ is scattered. Given any nonempty $S\subseteq X$, take an
isolated point of $e[S]$. The preimage of an open set isolating it
isolates a point of $S$. $\blacksquare$

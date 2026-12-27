---
name: 'Selective pseudocompactness implies feeble compactness'
kind: implication
hypotheses: [selectively-pseudocompact]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.feeblyCompact
---
## Statement

Every [selectively pseudocompact](../properties/selectively-pseudocompact.md)
space is [feebly compact](../properties/feebly-compact.md).

## Proof

Given a sequence of nonempty open sets $U_n$, choose $x_n\in U_n$ with a
cluster point $x$. Every neighbourhood of $x$ contains $x_n$ and therefore
meets $U_n$ for infinitely many $n$. $\blacksquare$

---
name: 'Countable pracompactness implies selective pseudocompactness'
kind: implication
hypotheses: [countably-pracompact]
conclusion: selectively-pseudocompact
status: lean
lean: TopologyByExample.CountablyPracompactSpace.selectivelyPseudocompact
---
## Statement

Every [countably pracompact](../properties/countably-pracompact.md) space
is [selectively pseudocompact](../properties/selectively-pseudocompact.md).

## Proof

Let $D$ be dense with every sequence in $D$ having a cluster point in the
ambient space. Given nonempty open sets $U_n$, choose $x_n\in U_n\cap D$.
The sequence $(x_n)$ has a cluster point as required. $\blacksquare$

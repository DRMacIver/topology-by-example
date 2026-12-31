---
name: Finiteness of certain projectively Rothberger weak P-spaces
kind: implication
hypotheses: [pseudocompact, totally-disconnected, countable-sets-closed, projectively-rothberger]
conclusion: finite
status: lean
lean: TopologyByExample.ClopenCantor.finite
---
## Statement

A [pseudocompact](../properties/pseudocompact.md),
[totally disconnected](../properties/totally-disconnected.md),
[projectively Rothberger](../properties/projectively-rothberger.md)
space in which [countable sets are closed](../properties/countable-sets-closed.md)
is [finite](../properties/finite.md).

## Proof

The set $I$ of isolated points is finite. Otherwise any countably
infinite subset of $I$ would be closed,
[contradicting pseudocompactness](closed-discrete-isolated-not-pseudocompact.md).
Thus $I$ is clopen. If its complement were nonempty, it would
[contain a nonempty connected clopen set](pseudocompact-projectively-rothberger-clopen-components.md).
By total disconnectedness this would give an isolated point outside $I$. $\blacksquare$

---
name: Open components in pseudocompact P-spaces
kind: implication
hypotheses: [pseudocompact, p-space]
conclusion: open-components
status: lean
lean: TopologyByExample.PseudocompactSpace.openComponents_of_pSpace
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md)
[P-space](../properties/p-space.md) has [open components](../properties/open-components.md).

## Proof

For a continuous real function $f$ the zero set
$\bigcap_{n\ge 1}\{x:|f(x)|<1/n\}$ is open by the P-space property.
Thus every cozero set is closed. Pseudocompactness now gives
[connected clopen neighbourhoods](pseudocompact-closed-cozeros-components.md)
at every point. $\blacksquare$

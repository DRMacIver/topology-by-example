---
name: 'Pseudocompactness and hitting'
order: 5
status: lean
lean: TopologyByExample.GammaTowers.Chain.pseudocompact
---
## Statement

The space $X(C)$ is pseudocompact if and only if $C$ is hitting.

## Proof

*Sufficiency.* A hitting chain gives
[countable compactness](countably-compact.md), hence
pseudocompactness.

*Necessity.* The [trace test](../../ordinal-trace-extensions/results/pseudocompactness.md)
makes the traces hitting. Every interval ending at $i$ has
trace contained in $C_i$. $\blacksquare$

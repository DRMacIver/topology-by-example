---
name: Closed compact neighbourhoods in core-compact countably paracompact submetacompact spaces
kind: implication
hypotheses: [core-compact, countably-paracompact, submetacompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CountablyParacompactSpace.locallyRelativelyCompact_of_core_submeta
---
## Statement

Every [core-compact](../properties/core-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[submetacompact](../properties/submetacompact.md) space
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

By core-compactness, each point has an open neighbourhood $U$ such
that every open cover of $X$ has a finite subfamily covering $U$.

Given a countable cover of $\overline U$ by open sets of $X$, add
$X\setminus\overline U$ and take a locally finite open refinement
covering $X$. Finitely many open neighbourhoods witnessing local
finiteness cover $U$. Thus only finitely many members of the refinement
meet $U$, and these cover $\overline U$ since every open set meeting
$\overline U$ meets $U$. Passing back to the original cover proves
that $\overline U$ is countably compact.

The closure inherits submetacompactness as a closed subspace.
It is therefore [compact](countably-compact-submetacompact-implies-compact.md). $\blacksquare$

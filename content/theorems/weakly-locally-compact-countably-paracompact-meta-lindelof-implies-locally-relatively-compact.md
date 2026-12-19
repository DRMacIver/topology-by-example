---
name: Closed compact neighbourhoods in weakly locally compact countably paracompact meta-Lindelöf spaces
kind: implication
hypotheses: [weakly-locally-compact, countably-paracompact, meta-lindelof]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CountablyParacompactSpace.locallyRelativelyCompact_of_weak_meta
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Take the interior $U$ of a compact neighbourhood of a given point.
Every open cover of $X$ has a finite subfamily covering $U$.

Given a countable cover of $\overline U$ by open sets of $X$, add
$X\setminus\overline U$ and take a locally finite open refinement
covering $X$. Finitely many open neighbourhoods witnessing local
finiteness cover $U$. Thus only finitely many members of the refinement
meet $U$, and these cover $\overline U$ since every open set meeting
$\overline U$ meets $U$. Passing back to the original cover proves
that $\overline U$ is countably compact.

The closure inherits the meta-Lindelöf property as a closed subspace.
It is therefore [compact](countably-compact-meta-lindelof-implies-compact.md). $\blacksquare$

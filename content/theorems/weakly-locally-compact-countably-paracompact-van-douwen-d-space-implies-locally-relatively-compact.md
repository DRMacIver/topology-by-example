---
name: Closed compact neighbourhoods in weakly locally compact countably paracompact D-spaces
kind: implication
hypotheses: [weakly-locally-compact, countably-paracompact, van-douwen-d-space]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CountablyParacompactSpace.locallyRelativelyCompact_of_weak_dSpace
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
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

The closed subspace $\overline U$ inherits the D-space property.
Indeed, extend a neighbourhood assignment to $X$ using ambient open
representatives on $\overline U$ and its complement elsewhere, then
restrict the resulting closed discrete set to $\overline U$.
Given an open cover of $\overline U$, assign each point a member
containing it. The closed discrete set obtained is countably compact
and discrete, hence finite, so its assigned sets form a finite subcover. $\blacksquare$

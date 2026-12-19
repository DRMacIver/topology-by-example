---
name: Generic points in hereditarily paracompact well-filtered spaces
kind: implication
hypotheses: [hereditarily-paracompact, well-filtered]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.quasiSober_of_hereditarilyParacompact_wellFiltered
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[well-filtered](../properties/well-filtered.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Let $S$ be irreducible and closed. Every nonempty relatively open
subset of $S$ is hyperconnected and paracompact. It is therefore
compact, since a locally finite family of nonempty open subsets in
a hyperconnected space must be finite.

The saturations of these nonempty relatively open subsets form a
filtered family, since any two such subsets have nonempty intersection.
They are compact, as finitely many open sets covering a set also cover
its saturation. Each meets $S$. By well-filteredness applied to
$X\setminus S$, their intersection meets $S$ at some $x$.
For every open $U$ meeting $S$, the saturation of $S\cap U$ is
contained in $U$, so $x\in U$. Thus $\overline{\{x\}}=S$. $\blacksquare$

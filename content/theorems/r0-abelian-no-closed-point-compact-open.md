---
name: "The compact-open topology for an abelian group acting on pairs"
kind: implication
hypotheses: [r0, abelian-homeomorphism-group, ~has-closed-point]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.DoubleRecognition.compactOpen
---
## Statement

Let $X$ be an [$R_0$](../properties/r0.md) space with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [no closed point](../properties/has-closed-point.md). Its homeomorphisms
[form a topological group for the compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

Every homeomorphism preserves every fibre of the
[double](rigid-indiscrete-double.md), so it preserves every open set.
For compact $K$ and open $U$, the condition $f(K)\subseteq U$ is
therefore equivalent to $K\subseteq U$. Thus every subbasic open set
of the group is empty or the whole group. In the indiscrete topology
composition and inversion are continuous. $\blacksquare$

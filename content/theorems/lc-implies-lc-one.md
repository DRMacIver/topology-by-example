---
name: Every $LC$ space is $LC^1$
kind: implication
hypotheses: [lc]
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.a5_3
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a5_3 _ _ h1)"
---
## Statement

Every [$LC$](../properties/lc.md) space is [$LC^1$](../properties/lc-one.md).

## Proof

Given a neighbourhood $U$ of $x$, take a smaller neighbourhood whose
inclusion into $U$ is nullhomotopic. By
[local path connectedness](lc-implies-locally-path-connected.md),
shrink it further to a path connected neighbourhood $V$ of $x$.
The inclusion $V\hookrightarrow U$ is still nullhomotopic.

Let $a,b\in V$. A contraction of $V$ in $U$ traces paths $A,B$
from $a,b$ to a common point. For any path $q$ from $a$ to $b$
in $V$, the contraction sweeps out a square showing that $q$
followed by $B$ is homotopic to $A$ relative to endpoints in $U$.
Following both sides by the reverse of $B$ shows that all such paths
$q$ are homotopic in $U$ relative to endpoints. $\blacksquare$

---
name: One-point compactifications of totally disconnected Hausdorff spaces
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t2, ~arg1.totally-disconnected, result.dim-at-most-one]
status: lean
lean: TopologyByExample.RswOnePoint.dimAtMostOne
lean_proof: "fun _ _ ↦ TopologyByExample.RswOnePoint.dimAtMostOne"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a [totally
disconnected](../properties/totally-disconnected.md) [Hausdorff](../properties/t2.md) space has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Let $U_1,\ldots,U_m$ be open sets covering $X^*$, with $\infty\in U_a$. The set $K=X\setminus U_a$
is compact, Hausdorff and totally disconnected, so it is zero-dimensional. Hence $K$ is the union of
disjoint sets $W_1,\ldots,W_m$ that are clopen in $K$ with $W_i\subseteq U_i$.

The sets $W_i$ are disjoint compact subsets of the Hausdorff space $X$, so there are disjoint open
sets $B_i\supseteq W_i$ in $X$. Put $V_i=U_i\cap B_i$ for $i\ne a$ and $V_a=U_a$. These sets are
open and cover $X^*$, because $W_a=\varnothing$ and so $K\subseteq\bigcup_{i\ne a}V_i$. The sets
$V_i$ with $i\ne a$ are disjoint, so each point lies in at most two members of the shrinking.
$\blacksquare$

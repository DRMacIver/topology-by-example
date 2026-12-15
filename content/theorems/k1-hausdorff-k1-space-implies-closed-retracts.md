---
name: A space that is $k_1$-Hausdorff and a $k_1$-space has closed retracts
kind: implication
hypotheses:
- k1-hausdorff
- k1-space
conclusion: closed-retracts
status: lean
lean: TopologyByExample.ForbiddenTriples.f18_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f18_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md) and [is a $k_1$-space](../properties/k1-space.md), then $X$ [has closed retracts](../properties/closed-retracts.md).

## Proof

Let $A$ be a retract and $r : X\to X$ a continuous map into $A$
fixing $A$ pointwise. Then $A=\{x : r(x)=x\}$. For any compact
$K\subseteq X$, the subspace $L=K\cup r(K)$ is compact, hence
Hausdorff by the $k_1$-Hausdorff property. The inclusion $K\to L$
and the restriction $r|_K : K\to L$ agree exactly on $A\cap K$.
This set is closed in $K$, since disjoint open neighbourhoods of
distinct values pull back to neighbourhoods whose intersection misses
the coincidence set. The $k_1$-space property now gives that $A$ is
closed in $X$. $\blacksquare$

## Examples

* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has a nonclosed retract and is $k_1$-Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a nonclosed retract and is a $k_1$-space.
* [The circle](../spaces/circle/index.md) is $k_1$-Hausdorff and is a $k_1$-space.

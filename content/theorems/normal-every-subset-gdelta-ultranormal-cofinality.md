---
name: "Cofinality of a minimal obstruction to ultranormality in a Q-space"
kind: general
concerns: {properties: [normal, every-subset-gdelta, ultranormal]}
status: lean
lean: TopologyByExample.EverySubsetGDelta.aleph0_lt_cof
---
## Statement

Let $X$ be a [normal](../properties/normal.md)
[Q-space](../properties/every-subset-gdelta.md).
Suppose every subspace of cardinality less than $|X|$ is
[ultranormal](../properties/ultranormal.md), but $X$ is not.
Then $\operatorname{cf}(|X|)>\aleph_0$.

## Proof

The space is [$T_1$](every-subset-gdelta-implies-t1.md).
If it were finite, it would be discrete and hence ultranormal.
Write $\kappa=|X|$ and enumerate $X$ by the ordinals below
$\kappa$. If $\kappa$ had countable cofinality, a countable
cofinal sequence in $\kappa$ would yield a cover of $X$ by
countably many initial segments, each of cardinality less than
$\kappa$. Each segment would be ultranormal, and the
[countable cover theorem](normal-every-subset-gdelta-ultranormal-cover.md)
would make $X$ ultranormal as well. $\blacksquare$

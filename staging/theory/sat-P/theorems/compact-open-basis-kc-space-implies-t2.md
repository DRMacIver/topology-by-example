---
name: 'KC spaces with a basis of compact open sets are Hausdorff'
kind: implication
hypotheses: [compact-open-basis, kc-space]
conclusion: t2
status: lean
lean: TopologyByExample.SatP.t2_of_kc_prespectral
---
## Statement

Every [KC](../properties/kc-space.md) space with a [basis of compact open sets](../properties/compact-open-basis.md) is [Hausdorff](../properties/t2.md).

## Proof

Let $X$ be KC with a basis of compact open sets, and let $x \neq y$ in $X$. Points of a KC space are closed, so $X \setminus \{y\}$ is an open neighbourhood of $x$, and it contains a compact open set $U$ with $x \in U$. As $X$ is KC, the compact set $U$ is closed, so $U$ and $X \setminus U$ are disjoint open sets containing $x$ and $y$ respectively. $\blacksquare$

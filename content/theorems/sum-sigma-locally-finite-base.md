---
name: A disjoint sum has a $\sigma$-locally finite base iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: sigma-locally-finite-base
status: lean
lean: TopologyByExample.CoreSumTransfers.sigmaLocallyFiniteBase_sum_iff
---
## Statement

The disjoint sum $X \sqcup Y$ has a [$\sigma$-locally finite base](../properties/sigma-locally-finite-base.md) if and only if both $X$ and $Y$ have a $\sigma$-locally finite base.

## Proof

*If $X$ and $Y$ have $\sigma$-locally finite bases.* Let $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ and $\mathcal{C} = \bigcup_{n \in \mathbb{N}} \mathcal{C}_n$ be $\sigma$-locally finite bases for $X$ and $Y$. Setting $\mathcal{F}_n = \mathcal{B}_n \cup \mathcal{C}_n$ (viewed as open subsets of $X \sqcup Y$) yields a base for $X \sqcup Y$. Each $\mathcal{F}_n$ is locally finite: every point $x \in X$ has a neighbourhood in $X$ meeting only finitely many sets of $\mathcal{B}_n$ and none of $\mathcal{C}_n$, and likewise for points in $Y$.

*If $X \sqcup Y$ has a $\sigma$-locally finite base.* Both $X$ and $Y$ embed as subspaces of $X \sqcup Y$, and having a $\sigma$-locally finite base is hereditary. $\blacksquare$

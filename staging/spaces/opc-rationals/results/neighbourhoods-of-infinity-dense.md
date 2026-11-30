---
name: Every neighbourhood of $\infty$ is dense
status: lean
lean: TopologyByExample.OpcRationals.dense_of_mem_nhds_infty
order: 1
---
## Statement

Every neighbourhood of $\infty$ in $X^*$ is dense.

## Proof

Let $N$ be a neighbourhood of $\infty$. It contains an open set containing
$\infty$, so $N \supseteq \{\infty\} \cup (\mathbb{Q} \setminus K)$ for a compact
set $K \subseteq \mathbb{Q}$. We show that every nonempty open set $U$ of $X^*$
meets $N$. If $\infty \in U$, this is clear. Otherwise $U$ is a nonempty open
subset of $\mathbb{Q}$. Since
[every compact subset of $\mathbb{Q}$ has empty interior](../../rationals/results/compact-sets-have-empty-interior.md),
$U$ is not contained in $K$, so $U$ contains a point of
$\mathbb{Q} \setminus K \subseteq N$. $\blacksquare$

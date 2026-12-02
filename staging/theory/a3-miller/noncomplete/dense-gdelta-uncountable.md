---
name: Dense G-delta sets without isolated points are uncountable
kind: general
status: lean
lean: TopologyByExample.BaireSections.not_countable_of_dense_isGδ
---
## Statement

Let $Y$ be a nonempty Baire $T_1$ space without isolated points.
Every dense $G_\delta$ subset of $Y$ is uncountable.

## Proof

Suppose that $S$ is a countable dense $G_\delta$ subset of $Y$.
For each $s\in S$, the complement $Y\setminus\{s\}$ is open by
the $T_1$ property and dense because $s$ is not isolated. The
Baire property makes their countable intersection $Y\setminus S$
dense. Both $S$ and $Y\setminus S$ are dense $G_\delta$ sets,
so their intersection is dense as well. This contradicts
nonemptiness of $Y$, since that intersection is empty.
$\blacksquare$

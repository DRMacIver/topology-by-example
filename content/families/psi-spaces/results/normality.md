---
name: 'Normality and arbitrary subfamilies'
order: 6
status: lean
lean: TopologyByExample.PsiPartitions.Data.normalSpace_iff
---
## Statement

The space $\Psi(\mathcal A)$ is [normal](../../../properties/normal.md)
if and only if every $S\subseteq I$ has a partitioner.

## Proof

*Sufficiency.* Given disjoint closed sets $F,G$, take a partitioner
for the labels of the tips lying in $F$. Use it to
[separate the sets by a clopen set](clopen.md).

*Necessity.* The two parts of the [set of tips](tips.md) with
labels in $S$ and $I\setminus S$ are closed. Choose disjoint open
neighbourhoods of the two parts. The natural points in the first
neighbourhood form a partitioner, since every trace is almost
contained in the neighbourhood of its own tip. $\blacksquare$

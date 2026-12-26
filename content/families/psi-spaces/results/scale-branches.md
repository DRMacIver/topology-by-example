---
name: 'Branches coded by scale graphs'
order: 13
when: [scale-branches]
status: lean
lean: TopologyByExample.PsiPartitions.Data.scaleBranches_profile
---
## Statement

Suppose the traces are the branches of the characteristic
functions of the graphs of a $\mathfrak b$-scale. Then
$|I|=\mathfrak b$ and every countable subset of $I$ has a
partitioner.

## Proof

The [graphs](scale-graphs.md) are $\mathfrak b$ in number and
admit partitioners for countable subfamilies. Their characteristic
functions are distinct and form a [$\lambda$-set](codes.md).
Different functions give different branches. The
[branch criterion](../../../theorems/psi-branches-pseudonormal.md)
gives pseudonormality, hence
[the required partitioners](pseudonormality.md). $\blacksquare$

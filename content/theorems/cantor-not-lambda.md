---
name: 'The Cantor space is not a $\lambda$-set'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.not_lambdaSet_univ
---
## Statement

Some countable subset of $2^{\mathbb N}$ is not a $G_\delta$ in
$2^{\mathbb N}$.

## Proof

Take a countable dense subset $D$. If it were a countable
intersection of open sets, all those sets would be dense.
The complement of each singleton in $D$ is also open and dense,
since the Cantor space has no isolated points. Intersecting the
two countable collections would give the empty set, contrary
to the Baire category theorem for the nonempty compact Hausdorff
space $2^{\mathbb N}$. $\blacksquare$

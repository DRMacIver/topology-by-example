---
name: 'Dense subspaces and the label space share four $\alpha$-properties'
order: 3
when: [t1-labels, isolated]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_iff
---
## Statement

Suppose $X$ is $T_1$ and all points other than $r$ are isolated.
Let $D$ be any dense subset of $G$, possibly $G$ itself.
For $k\in\{1,2,3,4\}$ the space $D$ has $\alpha_k$ if and only if
$X$ does.

## Proof

For each $a\in G$ use the continuous map $f_a:G\to X$ that reads the
label of steps above $a$ and gives $r$ elsewhere, as in the
[embedding proof](embedding.md). Then
$$
 N(a,U)=N(a,X)\cap f_a^{-1}(U)
$$
for each neighbourhood $U$ of $r$. The
[local coordinate theorem](../../../theorems/alpha-local-coordinate.md)
with the constant sequence $N(a,X)$ gives the implication from $X$
to $G$.

All four properties pass to subspaces, since the chosen set lies in
the union of the rows and convergence to a point of the subspace
is unchanged. Thus each property passes from $G$ to $D$ and then
from $D$ to the embedded copy of $X$. $\blacksquare$

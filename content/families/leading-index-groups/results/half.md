---
name: 'Dense subspaces have $\alpha_{1.5}$ exactly when the label space has $\alpha_1$'
order: 4
when: [t1-labels, isolated]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_half_iff
---
## Statement

Suppose $X$ is $T_1$ and all points other than $r$ are isolated.
Let $D$ be any dense subset of $G$, possibly $G$ itself. Then $D$
has $\alpha_{1.5}$ if and only if $X$ has $\alpha_1$.

## Proof

If $X$ has $\alpha_1$, then [so does $D$](alpha.md), giving
[$\alpha_{1.5}$](../../../theorems/alpha-1-implies-alpha-1-5.md).

For the converse fix $a\in D$. Use the
[label map](embedding.md) on $D$ and let $H=N(a,X)\cap D$.
For each $n$, prescribing agreement with $a$ below $n$ and any fixed
positive increase at $n$ gives a nonempty open set. Distinct increases
give disjoint sets and every one meets $D$. Thus $H$ has infinitely
many representatives of each label $e(n)$.

Inside $H$ the inverse image of $U$ is $N(a,U)\cap D$ for every
neighbourhood $U$ of $r$. Apply the
[infinite fibre theorem](../../../theorems/alpha-1-5-repeated-fibres.md)
to conclude that $X$ has $\alpha_1$. $\blacksquare$

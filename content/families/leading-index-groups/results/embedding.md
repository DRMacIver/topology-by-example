---
name: Every dense subset contains the label space
order: 2
when: [t1-labels, isolated]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_embedding
---
## Statement

Suppose $X$ is $T_1$ and all points other than $r$ are isolated.
Every dense subset $D$ of $G$ admits an embedding $X\to D$.

## Proof

Fix $a\in D$. For each $n$ the set of vectors above $a$ with first
difference at $n$ is nonempty, since it contains $a$ plus the $n$th
unit vector. It is open by [fixing a finite prefix](../values/zero-dimensional.md).
Choose $b_n\in D$ in this set. Map $r$ to $a$ and $e(n)$ to $b_n$.

The preimage of $N(a,U)\cap D$ is $U$ for every neighbourhood $U$
of $r$, so the map is continuous at $r$. All remaining points of
$X$ are isolated. To obtain a continuous left inverse, read the
label of each step above $a$, assigning $r$ elsewhere. At $a$
the preimage of $U$ contains $N(a,U)\cap D$, and away from $a$
the label is locally constant by the same finite prefix argument. $\blacksquare$

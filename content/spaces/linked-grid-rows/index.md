---
name: Linked grid rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LinkedGridRows
  module: TopologyByExample.Spaces.LinkedGridRows
forms:
  subject: the space of linked grid rows
---
## Definition

Let $G=\mathbb N\times\mathbb N$. Call $A\subseteq G$ *small* if
only finitely many columns $\{i\}\times\mathbb N$ meet $A$ in
infinitely many points.

For each $n\in\mathbb N$ take a pole $p_n$ and a grid
$D_n=\{d_{n,r}:r\in G\}$, all points distinct.
Write $R_n=\{p_n\}\cup D_n$. The grid points are isolated.
A set $U$ is open if for every $p_n\in U$ both conditions hold.

* The set $D_n\setminus U$ is finite.
* The set $\{r\in G:d_{n+1,r}\notin U\}$ is small.

Small sets are closed under taking subsets and finite unions.
Indeed, a column meeting a finite union in infinitely many points
must meet at least one of its members in infinitely many points.
Thus the conditions are preserved under finite intersections.
For a union containing $p_n$ use any member containing $p_n$.

## Description

As in the [linked compact rows](../linked-compact-rows/index.md),
two adjacent rows give a [compact neighbourhood](weakly-locally-compact.md)
of each point of the first. Here the space is
[countable](countable.md) and [$T_1$](t1.md), with
[dense isolated points](dense-isolated-points.md).
The [description of its compact subsets](results/compact-subsets.md)
gives a [countable $k$-network](countable-k-network.md).
Yet the space [fails pointwise countable type](pointwise-countable-type.md).
A compact set of countable character containing $p_0$ would have
to contain every pole.

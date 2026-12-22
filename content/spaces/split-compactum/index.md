---
name: Splitting compactum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitCompactum.Point
  module: TopologyByExample.Spaces.SplitCompactum.Base
forms:
  subject: the splitting compactum
---
## Definition

Well-order the subsets of $\mathbb N$. Say that $C$ *splits* $B$ if
both $B\cap C$ and $B\setminus C$ are infinite. Choose $C_B\subseteq B$
at each stage $B$ as follows.

* For finite $B$ take $C_B=B$.
* For infinite $B$ already split by an earlier choice, take $C_B=\varnothing$.
* Otherwise choose $C_B$ to split $B$, for instance by taking alternate
  terms of its increasing enumeration.

For each [ultrafilter](../../glossary/filter-and-ultrafilter.md) $u$ on
$\mathbb N$ form the point $q(u)$ of $\{0,1\}^{\mathcal P(\mathbb N)}$
whose $B$-coordinate is $1$ precisely when $C_B\in u$.
The **splitting compactum** $K$ is the set of these points with the
subspace topology from the product of discrete two-point spaces.

Write $p_n=q(\hat n)$ for the image of the principal ultrafilter
$\hat n=\{B\subseteq\mathbb N:n\in B\}$, put $N=\{p_n:n\in\mathbb N\}$
and write $R=K\setminus N$. The singleton coordinates distinguish the
points $p_n$ from one another and from the images of all free ultrafilters.

## Description

This [compact](compact.md) [Hausdorff](t2.md) space has a
[countable $\pi$-base](countable-pi-weight.md) of isolated points.
Splitting every infinite subset of the natural numbers prevents sequences
of these points from converging to points of $R$, and $K$ is
[not pseudoradial](pseudoradial.md). Yet every countable subset of $R$
has [second-countable closure](results/second-countable-closure.md).
This gives the [diagonal selection property $\alpha_1$](alpha-1.md)
and rules out [a copy of $\beta\mathbb N$](contains-beta-nat.md).

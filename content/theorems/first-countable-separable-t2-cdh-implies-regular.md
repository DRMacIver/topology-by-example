---
name: Regularity of first-countable separable countable dense homogeneous Hausdorff spaces
kind: implication
hypotheses: [countable-dense-homogeneous, first-countable, separable, t2]
conclusion: regular
status: lean
lean: TopologyByExample.CountableDenseHomogeneousSpace.regular_of_first_countable
---
## Statement

Every [first-countable](../properties/first-countable.md),
[separable](../properties/separable.md),
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
[Hausdorff](../properties/t2.md) space is [regular](../properties/regular.md).

## Proof

Suppose $X$ is nonempty. For each $x\in X$ fix a countable local base of open
sets $B(x,k)$, $k\in\mathbb N$. Enumerate the members of all these bases
at points of a countable dense set as $P_0,P_1,\ldots$. Every nonempty open
set contains some $P_n$.

Choose $x_n\in P_n$ recursively, avoiding the boundaries of all $B(x_i,k)$
with $i,k<n$. At each stage there are only finitely many such boundaries,
each closed with empty interior. Thus $E=\{x_n:n\in\mathbb N\}$ is a countable
dense set with the following property. For every $x\in E$ and neighbourhood
$U$ of $x$ there is a neighbourhood $V$ of $x$ with
$\overline V\cap E\subseteq U$.

Indeed, write $x=x_i$ and take $k$ with $B(x_i,k)\subseteq U$. A point
$x_j\in\overline{B(x_i,k)}\setminus U$ lies on the boundary of $B(x_i,k)$,
so $j\leq\max\{i,k\}$. By the Hausdorff property, each of these finitely
many exceptional points lies outside the closure of some neighbourhood of
$x$. Intersect those neighbourhoods with $B(x_i,k)$ to obtain $V$.

If regularity fails, there is a point $y$ with a neighbourhood $U$ that
contains no closed neighbourhood of $y$. For each $n$ choose
$y_n\in\overline{B(y,n)}\setminus U$. There is a homeomorphism $h$ of $X$
taking $E\cup\{y\}\cup\{y_n:n\in\mathbb N\}$ onto $E$. Choose a neighbourhood
$V$ of $h(y)$ with $\overline V\cap E\subseteq h(U)$. For some $n$ we have
$B(y,n)\subseteq h^{-1}(V)$. Then $h(y_n)\in\overline V\cap E$, contradicting
$y_n\notin U$. $\blacksquare$

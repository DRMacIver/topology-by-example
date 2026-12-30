---
name: Sequences with separated closures in functionally Hausdorff F-spaces
kind: general
concerns:
  properties: [countably-compact, functionally-hausdorff, f-space]
status: lean
lean: TopologyByExample.ExtremalTree.sequence_of_fSpace
---
## Statement

Let $K$ be an infinite [countably compact](../properties/countably-compact.md)
subset of a [functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md) $X$. There is a sequence $(x_n)$ in $K$
such that for disjoint $S,T\subseteq\mathbb N$ the sets
$\{x_n:n\in S\}$ and $\{x_n:n\in T\}$ have disjoint closures in $X$.

## Proof

The evaluation map
$$
e:X\longrightarrow\mathbb R^{C(X,\mathbb R)},\qquad e(x)(f)=f(x)
$$
is continuous and injective. The image $e[K]$ is infinite and countably
compact. Choose an accumulation point $a$ of this image in the image.

Recursively choose points $e(x_n)$ of $e[K]$ in pairwise disjoint open
sets $U_n$ of the product, keeping $a$ outside each $\overline{U_n}$.
At each step the complement of the earlier closures contains a point
$e(x_n)\ne a$. Inside that complement take an open neighbourhood of
$e(x_n)$ disjoint from a neighbourhood of $a$.

By complete regularity of the product shrink $U_n$ to a cozero
neighbourhood of $e(x_n)$ and take its preimage $V_n$ in $X$. For
disjoint $S,T\subseteq\mathbb N$, the unions
$$
\bigcup_{n\in S}V_n,\qquad \bigcup_{n\in T}V_n
$$
are disjoint cozero sets. Indeed, to see that a countable union is
cozero, take defining functions in $[0,1]$ and sum them with positive
summable weights. The sum is continuous by uniform convergence.
The two unions have disjoint closures by the F-space property, and
contain the required sets of terms. $\blacksquare$

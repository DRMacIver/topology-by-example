---
name: Wedge of copies
arity: 2
lean: "TopologyByExample.WedgeOfCopies {arg1} {arg2}"
notation: '{arg1}\bowtie{arg2}'
phrase: "the wedge of copies of {arg1} over {arg2}"
---
## Definition

Let $X$ be a nonempty space. Choose a *base point* $x_0\in X$. If $X$ has a point whose complement is [totally disconnected](../properties/totally-disconnected.md), then $x_0$ is such a point. Otherwise it is an arbitrary point.

Let $L$ be a space. The **wedge of copies** $X\bowtie L$ of $X$ over $L$ is the set obtained from the product $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point $*$, the *vertex*. We write $[x,l]$ for the image of $(x,l)$, so that $[x_0,l]=*$. A set $U\subseteq X\bowtie L$ is open if

- the set of all $(x,l)$ with $[x,l]\in U$ is open in $X\times L$, and
- if $*\in U$, then there is a neighbourhood $V$ of $x_0$ in $X$ such that $[x,l]\in U$ for all $x\in V$ and all $l\in L$.

These sets form a topology. If $L$ is empty, then so is $X\bowtie L$. For empty $X$ let $X\bowtie L$ be empty.

## Notes

In general the topology is coarser than the quotient topology, because the neighbourhoods of the vertex are uniform in $l$. The proofs of the properties of the wedge use the following facts, for a T₁ space $X$ with at least two points and a nonempty space $L$.

1. The map $q:X\times L\to X\bowtie L$ with $q(x,l)=[x,l]$ is continuous and surjective. The *projection* $\pi:X\bowtie L\to X$ with $\pi([x,l])=x$ is continuous, open and surjective. The sets $\pi^{-1}(V)$ with $V$ a neighbourhood of $x_0$ form a neighbourhood base at the vertex.
2. The complement of the vertex is an open subspace. It is the product $(X\setminus\{x_0\})\times L$.
3. For each $l\in L$ the *copy* $\{[x,l]:x\in X\}$ is a subspace homeomorphic to $X$. Any two copies meet only in the vertex. If $L$ is T₁, the copies are closed.
4. For each $x\in X$ with $x\ne x_0$ the *fibre* $\pi^{-1}(x)=\{[x,l]:l\in L\}$ is a closed subspace homeomorphic to $L$.

For the first fact, let $U$ be open and $V$ as in the definition. If $[x,l]\in U$ and $x\ne x_0$, then $U$ contains the image of a product neighbourhood of $(x,l)$, and if $x=x_0$, then $\pi(U)$ contains $V$. So $\pi(U)$ is open. In the second fact the subspace has the product topology, because the second condition in the definition is void for sets that do not contain the vertex. In the third fact, $\pi$ is a continuous inverse of the map $x\mapsto[x,l]$. If $L$ is T₁, the complement of the copy is the set of all $[x,m]$ with $x\neq x_0$ and $m\ne l$, which is open.

The wedge is [connected, path connected or strongly connected](../theorems/wedge-of-copies-connected.md) if and only if $X$ is, whatever the nonempty space $L$ is. If $X$ is a T₁ space with at least two points and $L$ is nonempty, the wedge is [Hausdorff, Urysohn, functionally Hausdorff, regular or completely regular](../theorems/wedge-of-copies-separation.md) if and only if both $X$ and $L$ have the same property.

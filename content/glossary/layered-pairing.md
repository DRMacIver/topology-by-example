---
name: Involutions with many limit pairs
aliases: [layered pairing]
topics: [basics, separation]
summary: An involution of a space and a labelling of its points by a partially ordered set, such that points of an orbit are limits of any two given sequences and have given labels.
---
## Definition

Let $X$ be a space and let $P$ be a set. A **layered pairing** of $X$ with labels in $P$ consists of a map $\sigma:X\to X$ with $\sigma\circ\sigma=\mathrm{id}$ and a function $\ell:X\to P$ with the following two properties.

1. Let $a,b:\mathbb N\to X$ be injective sequences, let $p\in P$, and let $D\subseteq X$ be countable. Then there are a [free ultrafilter](filter-and-ultrafilter.md) $u$ on $\mathbb N$ and a point $z\in X\setminus D$ with $\ell(z)=\ell(\sigma(z))=p$ such that $a$ converges to $z$ and $b$ converges to $\sigma(z)$ along $u$.
2. Let $U,V\subseteq X$ be nonempty open sets, let $p,q\in P$, and let $D\subseteq X$ be countable. Then there is a point $z\in U\setminus D$ with $\sigma(z)\in V$, $\ell(z)=p$ and $\ell(\sigma(z))=q$.

The set $\{z,\sigma(z)\}$ is the *orbit* of $z$. It has one point if $\sigma(z)=z$, and two points otherwise. The value $\ell(z)$ is the *label* of $z$.

By the second property for $D=U=V$, no nonempty open subset $U$ of $X$ is countable. In particular, $X$ has no isolated points. By the first property for $a=b$, every infinite subset of $X$ has accumulation points with every label.

## Existence

For every countable nonempty set of labels, layered pairings [exist on certain dense subspaces](../theorems/layered-pairing-dense-subspaces.md) of the [absolute](../operators/iliadis-absolute.md) of the Cantor set, of the [Stone space of the Lebesgue measure algebra](../spaces/measure-algebra-stone-space/index.md) and of the [remainder $\beta\mathbb N\setminus\mathbb N$](../spaces/stone-cech-remainder/index.md), since these spaces [have many limits along ultrafilters](../theorems/spaces-with-many-ultrafilter-limits.md). They are used for the [spaces of orbits of layered pairings](../families/layered-pairs/index.md).

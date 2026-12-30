---
name: 'A nonconstant continuous map between marked sums with Hausdorff target rows exists exactly when the target ultrafilter is Rudin–Keisler below the source ultrafilter'
kind: general
concerns: {properties: [hyperconnected, separable]}
status: lean
lean: TopologyByExample.SectionSum.comparison
---
## Statement

Let $X(p,a)$ and $X(q,b)$ be [marked sums](section-sum-density.md) of copies
of spaces $K$ and $L$ respectively. Suppose that $L$ is
[Hausdorff](../properties/t2.md) and that $q$ is
[free](../glossary/filter-and-ultrafilter.md). There is a nonconstant
continuous map $X(p,a)\to X(q,b)$ if and only if $q$ is *Rudin–Keisler below*
$p$, that is, $q=g_*p$ for some $g:\mathbb N\to\mathbb N$, where
$$
g_*p=\{A\subseteq\mathbb N:g^{-1}(A)\in p\}.
$$

## Proof

Let $m_n=(n,a_n)$ and let $f$ be a nonconstant continuous map. Choose
$x,y$ with distinct images, and disjoint neighbourhoods $U,W$ of
these images in the **ordinary** target sum. For any nonempty open $V$
of the coarsening, both $V\cup U$ and $V\cup W$ are open in the
coarsening. Their preimages are nonempty open sets. Their intersection
$f^{-1}(V)$ therefore contains $m_n$ for a set of indices belonging
to $p$.

Let $g(n)$ be the row of $f(m_n)$. For every $A\in q$ the union of the
target rows in $A$ is a nonempty open set. Its preimage contains the
marks indexed by $g^{-1}(A)$, which belongs to $p$. Thus $q\subseteq g_*p$,
so the ultrafilters are equal.

Conversely, send the whole $n$th row to the marked point of row $g(n)$.
The preimage of every nonempty open set is a union of rows indexed by
a member of $p$ and so is open. As $q$ is free, no singleton belongs to $g_*p$, so $g$ is not constant and
neither is this map. $\blacksquare$

The first paragraph of the proof also shows that every nonconstant continuous
map $X(p,a)\to X(q,b)$ has dense image.

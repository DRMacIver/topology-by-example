---
name: Continuous maps between marked sums detect the Rudin–Keisler order
kind: general
concerns: {properties: [hyperconnected, separable]}
status: lean
lean: TopologyByExample.SectionSum.comparison
---
## Statement

Let $X(p,a)$ and $X(q,b)$ be [marked sums](section-sum-density.md)
with free ultrafilters $p,q$ and nonempty rows $K,L$ respectively.
Assume $L$ is Hausdorff. A nonconstant continuous map
$X(p,a)\to X(q,b)$ exists if and only if $q$ is a Rudin–Keisler
image of $p$, meaning that $q=g_*p$ for some $g:\mathbb N\to\mathbb N$.
Here $A\in g_*p$ means $g^{-1}(A)\in p$.
Every such nonconstant continuous map has dense image.

## Proof

Let $m_n=(n,a_n)$ and let $f$ be a nonconstant continuous map. Choose
$x,y$ with distinct images, and disjoint neighbourhoods $U,W$ of
these images in the **ordinary** target sum. For any nonempty open $V$
of the coarsening, both $V\cup U$ and $V\cup W$ are open in the
coarsening. Their preimages are nonempty open sets. Their intersection
$f^{-1}(V)$ therefore contains $m_n$ for a set of indices belonging
to $p$. In particular $f$ has dense image.

Let $g(n)$ be the row of $f(m_n)$. For every $A\in q$ the union of the
target rows in $A$ is a nonempty open set. Its preimage contains the
marks indexed by $g^{-1}(A)$, which belongs to $p$. Thus $q\subseteq g_*p$,
so the ultrafilters are equal.

Conversely, send the whole $n$th row to the marked point of row $g(n)$.
The preimage of every nonempty open set is a union of rows indexed by
a member of $p$ and so is open. As $q$ is free, $g$ is nonconstant. $\blacksquare$

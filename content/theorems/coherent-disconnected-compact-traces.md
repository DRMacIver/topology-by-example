---
name: 'Closed unions with compact subsets of totally disconnected subspaces in coherent $k_2$-spaces'
kind: general
concerns:
  properties: [coherent, k2-space, totally-disconnected, compact]
status: lean
lean: TopologyByExample.CoherentDispersion.closed_union
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$k_2$-space](../properties/k2-space.md), $Y$ a
[totally disconnected](../properties/totally-disconnected.md) subspace
and $L$ a closed subset of $X$. Suppose each $y\in Y$ has no
[generalisation](../glossary/specialisation-preorder.md) other than
itself in $\overline Y$, and every specialisation of $y$ other than
itself belongs to $L$. If $A\subseteq Y$ is
[compact](../properties/compact.md), then $A\cup L$ is closed in $X$.

## Proof

Write $\uparrow B$ for the saturation of $B$, the set of all
generalisations of points of $B$. An open set containing $B$ contains
$\uparrow B$, so the saturation of a compact set is compact.

Let $f\colon K\to X$ be continuous with $K$ compact Hausdorff, and
take $t\in\overline{f^{-1}(A)}$. For each closed neighbourhood $N$
of $t$ the set
$$
F_N=A\cap{\uparrow f[N]}
    ={\uparrow A}\cap{\uparrow f[N]}\cap\overline Y
$$
is nonempty and compact. Indeed, the equality follows from the
hypothesis on generalisations. The first two sets on the right have
compact intersection by coherence, and the third is closed.

The $F_N$ form a filtered family, since $F_{N\cap M}\subseteq F_N\cap F_M$.
There is a minimal closed subset $B$ of $A$ meeting every $F_N$.
For a decreasing chain of such closed sets their intersection meets
each $F_N$ by its compactness, so Zorn's lemma applies. If $B$ were
the union of two proper closed subsets, each would miss some $F_N$,
so $B$ itself would miss one by filteredness. Thus $B$ is irreducible,
hence connected, and so consists of a single point $b$ by total
disconnectedness.

Every open neighbourhood $U$ of $f(t)$ contains $f[N]$ for some
closed neighbourhood $N$ of $t$, by regularity of $K$. Thus it
contains $F_N$, hence $b$. This makes $f(t)$ a specialisation of $b$,
so $f(t)\in A\cup L$. Since $f^{-1}(L)$ is closed, $f^{-1}(A\cup L)$
is closed. The $k_2$ property finishes the proof. $\blacksquare$

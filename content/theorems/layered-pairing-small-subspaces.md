---
name: Layered pairings on small subspaces
kind: general
status: lean
lean: TopologyByExample.LayeredPairing.exists_small
---
## Statement

Let $X$ be a space with a base with at most $\mathfrak c$ elements, let $P$ be a countable set, and let $(\sigma,\ell)$ be a [layered pairing](../glossary/layered-pairing.md) of $X$ with labels in $P$. Let $D\subseteq X$ be a nonempty set with $|D|\le\mathfrak c$. Then there is a set $B$ with $D\subseteq B\subseteq X$, $|B|\le\mathfrak c$ and $\sigma(B)\subseteq B$ such that the restrictions of $\sigma$ and $\ell$ to $B$ form a layered pairing of the subspace $B$.

## Proof

Fix a base $\mathcal W$ of $X$ with $|\mathcal W|\le\mathfrak c$. For two injective sequences $a,b$ in $X$, a sequence $d$ in $X$ and an element $p\in P$ we choose a point $z$ as in the first property of a layered pairing, where the countable set is the set of terms of $d$. For nonempty $U,V\in\mathcal W$, a sequence $d$ and $p,q\in P$ we choose a point $z$ as in the second property.

Let $B$ be the smallest set that contains $D$ and that contains $\sigma(x)$ for all $x\in B$ and the chosen points for all sequences $a,b,d$ in $B$ with $a$ and $b$ injective. Every point of $B$ is given by a tree without infinite branches in which each vertex is labelled by one of at most $\mathfrak c$ symbols and has at most countably many successors. There are at most $\mathfrak c$ such trees, so $|B|\le\mathfrak c$.

Every countable subset of $B$ is contained in the set of terms of a sequence in $B$. This gives the first property for $B$, because convergence to a point of $B$ along an ultrafilter means the same in $B$ and in $X$. For the second property let $U\cap B$ and $V\cap B$ be nonempty, with $U$ and $V$ open in $X$. There are nonempty $U',V'\in\mathcal W$ with $U'\subseteq U$ and $V'\subseteq V$, and the point $z$ chosen for $U'$ and $V'$ has the required properties. $\blacksquare$

---
name: Existence of layered pairings
kind: general
status: lean
lean: TopologyByExample.LayeredPairing.exists_layeredPairing
---
## Statement

Let $X$ be a regular Hausdorff space without isolated points. Suppose that the following conditions hold.

- $|X|=2^{\mathfrak c}$, and $X$ has a base with at most $\mathfrak c$ elements.
- The space $X$ is not [countably tight](../properties/countable-tightness.md).
- For any injective sequences $a,b:\mathbb N\to X$ and any set $F\subseteq X$ with $|F|<2^{\mathfrak c}$ there is a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$ along which $a$ and $b$ converge to points of $X\setminus F$.

Let $P$ be a set with $|P|\le2^{\mathfrak c}$, let $o\in P$, and let $A\subseteq X$ be a set with $|A|<2^{\mathfrak c}$. Then there is a [layered pairing](../glossary/layered-pairing.md) $(\sigma,\ell)$ of $X$ with labels in $P$ such that $\sigma(x)=x$ and $\ell(x)=o$ for all $x\in A$.

## Proof

Fix a base $\mathcal W$ of $X$ with $|\mathcal W|\le\mathfrak c$. A *request* of the first kind consists of two injective sequences $a$ and $b$ in $X$ and an element $p\in P$. A request of the second kind consists of two nonempty sets $U,V\in\mathcal W$ and $p,q\in P$. There are at most $(2^{\mathfrak c})^{\aleph_0}\cdot2^{\mathfrak c}=2^{\mathfrak c}$ requests.

A pair $(z,w)$ of points of $X$ *satisfies* a request of the first kind if $a$ converges to $z$ and $b$ converges to $w$ along some free ultrafilter. It satisfies a request of the second kind if $z\ne w$, $z\in U$ and $w\in V$. Let $F\subseteq X$ be a set with $|F|<2^{\mathfrak c}$. Every request is satisfied by a pair of points outside $F$. For the first kind this is the third condition. For the second kind it is enough to show that a nonempty open set $U$ is not contained in such a set $F$. The set $U$ contains a closed set with nonempty interior, and this set contains an injective sequence. By the third condition for $a=b$, the sequence has a limit outside $F$ along some ultrafilter, and the limit belongs to $U$. So there are a point $z\in U\setminus F$ and a point $w\in V\setminus(F\cup\{z\})$.

We list all pairs $(j,r)$ of a request $j$ and a real number $r$ in a well-ordered sequence of length at most $2^{\mathfrak c}$. By transfinite recursion we choose for each $(j,r)$ a pair $(z_{j,r},w_{j,r})$ that satisfies $j$ and consists of points outside $A$ and different from all points chosen before. Let $\sigma$ interchange $z_{j,r}$ and $w_{j,r}$ for all $(j,r)$, and let it fix all other points. If $j$ is of the first kind, let $\ell(z_{j,r})=\ell(w_{j,r})=p$. If $j$ is of the second kind, let $\ell(z_{j,r})=p$ and $\ell(w_{j,r})=q$. This is possible since $z_{j,r}\ne w_{j,r}$. Let $\ell$ have the value $o$ at all other points. In particular, the points of $A$ are fixed and have the label $o$.

For a given request $j$ the points $z_{j,r}$ are different for different $r$. So for every countable set $D$ there is some $r$ with $z_{j,r}\notin D$. This gives the first property of a layered pairing. For the second one, let $U$ and $V$ be nonempty open sets. They contain nonempty members of $\mathcal W$, and we use a request for these. $\blacksquare$

---
name: 'If $2^{\aleph_1}>\mathfrak c$, sequentially discrete spaces with at most $\mathfrak c$ points are anticompact'
kind: implication
hypotheses: [sequentially-discrete, cardinality-at-most-c]
conclusion: anticompact
axioms: [~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.anticompactSpace_of_sequentiallyDiscrete_card_le
lean_proof: "TopologyByExample.anticompactSpace_of_sequentiallyDiscrete_card_le h2 a1"
---
## Statement

Assume that [$2^{\aleph_1}\ne\mathfrak c$](../axioms/continuum-power-aleph-one.md). Every [sequentially discrete](../properties/sequentially-discrete.md) space with [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md) is [anticompact](../properties/anticompact.md).

## Proof

Since $\mathfrak c=2^{\aleph_0}\le2^{\aleph_1}$, the hypothesis gives $2^{\aleph_1}>\mathfrak c$. We show that an infinite compact subspace $K$ of a sequentially discrete space has at least $2^{\aleph_1}$ points. Closures are taken in $K$. No sequence of distinct points of $K$ converges in $K$.

*Claim 1: if $S\subseteq K$ is infinite and $M\subseteq K$ is finite, then some infinite $T\subseteq S$ has $\overline T\cap M=\varnothing$.* For one point $x$, take a sequence of distinct points of $S$. It does not converge to $x$, so some open $U\ni x$ misses infinitely many of its terms. Let $T$ be the set of these terms. Repeat this for each point of $M$ in turn.

*Claim 2: if $F_0\supseteq F_1\supseteq\cdots$ are infinite closed subsets of $K$, then $M=\bigcap_nF_n$ is infinite.* Suppose that $M$ is finite. Choose distinct points $y_n\in F_n$. By Claim 1 there is an infinite $T\subseteq\{y_n:n\in\mathbb N\}$ with $\overline T\cap M=\varnothing$. Each $F_n$ contains all but finitely many points of $T$, so the closed sets $\overline T\cap F_n$ are nonempty and decreasing. By compactness they have a common point, which lies in $\overline T\cap M$, a contradiction.

*Claim 3: every infinite closed $F\subseteq K$ contains two disjoint infinite closed sets.* Suppose not, and let $G,H\subseteq F$ be infinite and closed. If $G\cap H$ were finite, Claim 1 would give an infinite $T\subseteq G$ with $\overline T\cap G\cap H=\varnothing$. Then $\overline T\subseteq G$ and $H$ would be disjoint infinite closed sets. Thus the infinite closed subsets of $F$ are closed under finite intersections, and by compactness they have a common point $x$. By Claim 1 some infinite $T\subseteq F$ has $x\notin\overline T$. This contradicts the choice of $x$, since $\overline T$ is an infinite closed subset of $F$.

Now construct infinite closed sets $F_s\subseteq K$ for the functions $s:\alpha\to\{0,1\}$ with $\alpha<\omega_1$. Put $F_\varnothing=K$. By Claim 3 choose disjoint infinite closed subsets $F_{s0}$ and $F_{s1}$ of $F_s$. When $\alpha$ is a limit, let $F_s=\bigcap_{\beta<\alpha}F_{s|\beta}$. This is the intersection of a decreasing sequence of these sets, since $\alpha$ is a countable ordinal, and it is infinite by Claim 2.

For each $v:\omega_1\to\{0,1\}$ the sets $F_{v|\alpha}$ with $\alpha<\omega_1$ have a common point by compactness. Different functions $v$ give different points, because they separate at the first coordinate where they differ. Hence $|K|\ge2^{\aleph_1}$. $\blacksquare$

---
name: 'Countably compact spaces with a $G_\delta$-diagonal are compact'
kind: implication
hypotheses: [countably-compact, gdelta-diagonal]
conclusion: compact
status: lean
lean: TopologyByExample.SatG.compact_of_countablyCompact_gdelta_diagonal
---
## Statement

Every [countably compact](../properties/countably-compact.md) space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) is [compact](../properties/compact.md).

## Proof

Write the diagonal as $\bigcap_n W_n$ with each $W_n$ open in $X \times X$. For each $n$ let $\mathcal{G}_n$
be the family of open sets $U$ with $U \times U \subseteq W_n$, and for a point $x$ let
$\operatorname{st}_n(x)$ be the union of the members of $\mathcal{G}_n$ containing $x$. Each
$\operatorname{st}_n(x)$ is open and contains $x$ (the open set $W_n$ contains $(x,x)$, hence a box
$U \times V$ about it, and $U \cap V \in \mathcal{G}_n$). Moreover $y \in \operatorname{st}_n(x)$ if and only
if some member of $\mathcal{G}_n$ contains both, so the relation is symmetric, and if
$y \in \operatorname{st}_n(x)$ for every $n$ then $(x,y) \in \bigcap_n W_n$, that is, $y = x$.

Suppose $X$ is countably compact but not compact. Among the open covers with no finite subcover,
ordered by inclusion, Zorn's lemma gives a maximal family $\mathcal{M}$: the union of a chain of such
families again has no finite subcover, since a finite subfamily lies in one member of the chain. By
maximality, whenever an open set $U$ is not in $\mathcal{M}$, some finite subfamily of $\mathcal{M}$
together with $U$ covers $X$. Also no countable subfamily of $\mathcal{M}$ covers $X$, for countable
compactness would then give a finite subcover.

*Claim A.* For every $x$ there is $n$ with $\operatorname{st}_n(x) \in \mathcal{M}$. Otherwise, for each $n$ there
is a finite $\mathcal{F}_n \subseteq \mathcal{M}$ with $\operatorname{st}_n(x) \cup \bigcup \mathcal{F}_n = X$. Choose
$M_0 \in \mathcal{M}$ containing $x$. Every $y \neq x$ lies outside some $\operatorname{st}_n(x)$, hence in
$\bigcup \mathcal{F}_n$; so $\{M_0\} \cup \bigcup_n \mathcal{F}_n$ is a countable subfamily of
$\mathcal{M}$ covering $X$, a contradiction.

*Claim B.* For each $n$, the set $Y_n = \{x : \operatorname{st}_n(x) \in \mathcal{M}\}$ is covered by finitely many
members of $\mathcal{M}$. Call a subset $s \subseteq Y_n$ separated if $y \notin \operatorname{st}_n(x)$ for all
distinct $x, y \in s$. Take, by Zorn's lemma, a maximal separated set $s$. It is finite: otherwise it
contains an injective sequence $(x_k)$, which has a cluster point $z$ by countable compactness; a member
$U \in \mathcal{G}_n$ containing $z$ then contains $x_i$ and $x_k$ for some $i \neq k$, whence
$x_k \in \operatorname{st}_n(x_i)$, contradicting separation. By maximality every $y \in Y_n$ lies in
$\operatorname{st}_n(x)$ for some $x \in s$ (using symmetry), and each such star belongs to $\mathcal{M}$ because
$x \in Y_n$. So finitely many members of $\mathcal{M}$ cover $Y_n$.

By Claim A, $X = \bigcup_n Y_n$, and by Claim B this is covered by countably many members of
$\mathcal{M}$, a contradiction. $\blacksquare$

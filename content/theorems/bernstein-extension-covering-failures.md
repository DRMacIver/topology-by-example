---
name: Covering properties that fail in a Bernstein extension
kind: transfer
operator: bernstein-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.sigma-compact]
  - [~result.core-compact]
  - [~result.k-menger]
status: lean
lean: TopologyByExample.BernsteinExtension.not_kMenger
lean_proof: >-
  ⟨TopologyByExample.BernsteinExtension.not_sigmaCompactSpace,
  TopologyByExample.BernsteinExtension.not_coreCompactSpace,
  TopologyByExample.BernsteinExtension.not_kMenger⟩
---
## Statement

If $X$ and $N$ are nonempty, then the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is not [σ-compact](../properties/sigma-compact.md), not [core-compact](../properties/core-compact.md) and not [$k$-Menger](../properties/k-menger.md).

## Proof

The notation is that of the operator's page.

*Accumulation points of codes.* Let $S\subseteq\omega_1$ be uncountable. Then $\overline{r(S)}$ is an uncountable closed set, so
it contains a point $y\in P_*$. Hence some $\alpha_n\in S$ satisfy $r(\alpha_n)\to y$. Each value occurs only finitely often
among them. After passing to a subsequence, the $\alpha_n$ are distinct. As $y$ lies in no set $P_c$, every set
$\{\alpha_k:k\ge n\}$ is small for every $f(x)$. So $C_n=\bigcup_{k\ge n}N_{\alpha_k}$ is closed for each $n$.

*A compact set meets only countably many shared copies.* Otherwise, let $S$ be the set of all $\alpha$ for which the compact set
$K$ meets $N_\alpha$. Then $K$ meets infinitely many of the copies whose union is the closed set $C_0$. This contradicts fact (A)
on [compact sets](../operators/bernstein-extension.md). So countably many compact sets do not cover the uncountably many
nonempty shared copies, and the space is not σ-compact.

*Core-compactness.* Let $x\in X$, and suppose that some open $V\ni x$ is such that every open cover of the whole space has a finite
subfamily covering $V$. The set $V$ contains $N_\alpha$ for uncountably many $\alpha$. Take the sequence above for the set $S$ of
these $\alpha$. The complements of the sets $C_n$ increase and cover the space, since each point lies in at most one $N_{\alpha_k}$.
But $V$ contains all $N_{\alpha_k}$, so it is contained in none of these complements.

*The sequence of $k$-covers.* Fix $x\in X$ and a point $q_\alpha\in N_\alpha$ for each $\alpha$. There is a point $z\in P_{f(x)}$
all of whose neighbourhoods contain $r(\alpha)$ for uncountably many $\alpha$. Indeed, let $D$ be the closed set of all points
of $\mathcal C$ with this property. The complement of $D$ is a countable union of open sets each containing only countably many
codes. If $D$ were countable, there would be only countably many codes. So $D$ is an uncountable closed set and meets $P_{f(x)}$. Let
$W_0\supseteq W_1\supseteq\dots$ be a neighbourhood base at $z$, and let $\mathcal U_n$ be the family of the complements of the
copies $N_\alpha$ with $r(\alpha)\in W_n$. Every compact set meets only countably many shared copies, so $\mathcal U_n$ is a
$k$-cover.

Let $\mathcal F_n\subseteq\mathcal U_n$ be finite. Let $K$ consist of $x$ and the points $q_\alpha$ for which the complement of
$N_\alpha$ belongs to some $\mathcal F_n$. An open set $U\ni x$ misses only a set of shared copies that is small for $f(x)$. So
the closure of their codes is disjoint from some $W_m$. Therefore $U$ contains all points of $K$ except some of the finitely many
that come from $\mathcal F_0,\dots,\mathcal F_{m-1}$. Hence $K$ is compact. But no member of $\bigcup_n\mathcal F_n$ contains $K$.
So the space is not $k$-Menger. $\blacksquare$

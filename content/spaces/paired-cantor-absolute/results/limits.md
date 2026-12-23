---
name: Limits of two sequences along one ultrafilter
status: lean
lean: TopologyByExample.PairedCompact.exists_limits
order: 1
---
## Statement

Let $Z$ be the [absolute of the Cantor set](../index.md), let $a,b:\mathbb N\to Z$ be injective, and let $F\subseteq Z$ be a set with fewer than $2^{\mathfrak c}$ points. Then there is a free ultrafilter $u$ on $\mathbb N$ such that the limits of $a$ and of $b$ along $u$ are not in $F$.

## Proof

Since $Z$ is a compact Hausdorff space, every sequence in $Z$ has a unique limit along every ultrafilter. We call an injective sequence *discrete* if every term has a neighbourhood that contains no other term.

*Claim: if $c$ is a discrete sequence, then its limits along different ultrafilters are different.* Since $Z$ is regular, each $c_n$ has an open neighbourhood $W_n$ whose closure contains no other term of $c$. The sets $V_n=W_n\setminus\bigcup_{m<n}\overline{W_m}$ are open and pairwise disjoint, and $c_n\in V_n$. Let $u\ne v$ be ultrafilters. There is a set $A\in u$ with $\mathbb N\setminus A\in v$. The open sets $\bigcup_{n\in A}V_n$ and $\bigcup_{n\notin A}V_n$ are disjoint. So their closures are disjoint, because $Z$ is extremally disconnected. These closures contain the limits of $c$ along $u$ and $v$.

Every infinite subset of a Hausdorff space contains the terms of a discrete sequence. Applied to the set of all terms of $a$, this gives an injective map $k_0:\mathbb N\to\mathbb N$ such that $a\circ k_0$ is discrete. The sequence $b\circ k_0$ is injective. So there is an injective map $k_1:\mathbb N\to\mathbb N$ such that $b\circ k_0\circ k_1$ is discrete. Let $k=k_0\circ k_1$. Then $a\circ k$ and $b\circ k$ are discrete. There are $2^{\mathfrak c}$ free ultrafilters $v$ on $\mathbb N$. By the claim fewer than $2^{\mathfrak c}$ of them give a limit of $a\circ k$ or of $b\circ k$ in $F$. Choose a free ultrafilter $v$ for which both limits are outside $F$. The image $u$ of $v$ under $k$ is a free ultrafilter, and the limits of $a$ and $b$ along $u$ are the limits of $a\circ k$ and $b\circ k$ along $v$. $\blacksquare$

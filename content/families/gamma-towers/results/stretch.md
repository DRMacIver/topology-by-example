---
name: 'Replacing a stage by a countable block'
order: 20
status: lean
lean: TopologyByExample.GammaTowers.Chain.stretch_inc
---
## Statement

Write $\omega_1$ as $\omega_1$ consecutive blocks of order
type $\omega$, with positions $(i,m)$ in lexicographic order.
For each position choose a binary sequence $r_{i,m}$.
Code pairs $(s,m)$ of finite binary words and integers by
distinct integers. Give a code with $m\le |s|$ the label
$|s|$, and label every remaining integer by itself.
Write $q$ for this labelling.

Define the *stretched chain* by
$$
 \begin{aligned}
 S_{i,m}&=\{\operatorname{code}(r_{i,m}\upharpoonright n,m):
     n\in E_i,\ n\ge m\},\\
 D_{i,m}&=q^{-1}(C_i)\cup\bigcup_{k<m} S_{i,k}.
 \end{aligned}
$$
This is a chain and its increment at $(i,m)$ is exactly
$S_{i,m}$.

## Proof

Each position has only countably many predecessors, and
there are uncountably many positions. Thus this ordering
has type $\omega_1$ and $(i,m+1)$ succeeds $(i,m)$.

The map $q$ is onto by using words of any given length
with second coordinate $0$. Its fibres are finite, as there
are only finitely many words of length $n$ and finitely
many $m\le n$. Thus inverse images preserve almost inclusion.
Each $S_{i,m}$ is infinite and lies over $E_i$, hence
misses $q^{-1}(C_i)$. Within one block the sets $S_{i,m}$
are disjoint by the second coordinate. This proves the
increment formula and strict increase within a block.

For $i<j$, both $C_i$ and $E_i$ are almost contained in
$C_j$, so every $D_{i,m}$ is almost contained in every
$D_{j,k}$. Strictness follows from the infinite increment
at $(i,m)$ and almost inclusion of $D_{i,m+1}$ in $D_{j,k}$. $\blacksquare$

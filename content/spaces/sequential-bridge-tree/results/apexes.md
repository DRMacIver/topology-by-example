---
name: The apexes
order: 5
status: lean
lean: TopologyByExample.SequentialBridgeTree.apex_closed_discrete_uncountable
---
## Statement

The set of apexes is closed and discrete, and it is uncountable.

## Proof

Let $D\subseteq I$ and let $S=\{a_i:i\in D\}$. We show that $X\setminus S$ is
open. Let $w$ be a vertex and let $x_n\in B$ converge to $x\in Y$. Each
$r_w(x_n)$ is a child of $w$, hence not an apex, so $r_w(x_n)\in X\setminus S$
for every $n$. Therefore $X\setminus S$ is open, and every set of apexes is
closed. Taking $D=I$, the set of apexes is closed. For an apex $a_i$, the set of
the other apexes is closed, so its complement is an open set meeting the set of
apexes only in $a_i$. Thus each apex is isolated in the subspace of apexes, which
is therefore discrete. The apexes are distinct for distinct indices, and the index
set $I=\omega_1\times\mathbb N$ is uncountable, so there are uncountably many
apexes. $\blacksquare$

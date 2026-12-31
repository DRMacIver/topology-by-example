---
name: 'Testing $k$-networks with convergent sequences'
kind: general
concerns:
  properties: [countable-k-network, sigma-locally-finite-k-network, sequentially-compact]
status: lean
lean: TopologyByExample.isKNetwork_of_sequence_tails
---
## Statement

Let $\mathcal N$ be a family of subsets of $X$ such that each compact
set meets at most countably many members. Suppose that whenever
$x_n\to x$ and $U$ is an open neighbourhood of $x$, finitely many
members of $\mathcal N$ contained in $U$ cover a tail of the sequence.
Then $\mathcal N$ is a [$k$-network](../properties/countable-k-network.md).

## Proof

Applying the hypothesis to constant sequences shows that $\mathcal N$
is a network. Fix a compact set $K$ and an open set $U$ containing
$K$. The nonempty traces of $\mathcal N$ on $K$ give $K$ a countable
network, so $K$ is
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md)
and therefore
[sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).

Write the members of $\mathcal N$ meeting $K$ and contained in $U$
as an increasing union of finite families $\mathcal F_n$. If none
covers $K$, take $x_n\in K\setminus\bigcup\mathcal F_n$. A subsequence
converges to some $x\in K$. Finitely many members of $\mathcal N$
contained in $U$ cover its tail. Discard any of them missing $K$.
The remaining members all belong to $\mathcal F_n$ for sufficiently
large $n$, contradicting the choice of $x_n$ along the subsequence.
$\blacksquare$

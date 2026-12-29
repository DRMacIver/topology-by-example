---
name: 'Rectangles meeting compact sets in countably many ways'
kind: general
concerns: {properties: [countable-k-network, sigma-locally-finite-k-network]}
status: lean
lean: TopologyByExample.IsKNetwork.of_rectangles_of_countable_hits
---
## Statement

Let $\mathcal B$ and $\mathcal C$ be $k$-networks for $X$ and $Y$.
Suppose $\mathcal D$ is a family of subsets of $X\times Y$ containing
all rectangles $B\times C$ with $B\in\mathcal B$ and $C\in\mathcal C$,
and each compact set meets only countably many members of $\mathcal D$.
Then $\mathcal D$ is a $k$-network.

## Proof

Use the [sequence test](k-network-sequence-tail-test.md).
Given $(x_n,y_n)\to(x,y)$ and an open neighbourhood $U$ of $(x,y)$,
choose open sets $V,W$ with $(x,y)\in V\times W\subseteq U$.
A tail of $(x_n)$ together with $x$ forms a compact set inside
$V$, covered by finitely many members of $\mathcal B$ contained
in $V$. Similarly finitely many members of $\mathcal C$ contained
in $W$ cover a tail of $(y_n)$. Taking all rectangles from these
two finite families covers a tail of $(x_n,y_n)$ inside $U$.
$\blacksquare$

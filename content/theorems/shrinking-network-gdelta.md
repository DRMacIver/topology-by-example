---
name: 'A $G_\delta$ test by decreasing subsets'
kind: general
concerns:
  properties: [sigma-locally-finite-network, gdelta-space]
status: lean
lean: TopologyByExample.FanTightness.gdelta_network
---
## Statement

Let $X$ have a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Suppose $S\subseteq X$ satisfies the following test at every $x\notin S$.
For each decreasing sequence $D_n$ eventually contained in each
neighbourhood of $x$, some $\overline{D_n}$ misses $S$.
Then $S$ is $G_\delta$.

## Proof

Write the network as $\bigcup_i\mathcal B_i$, where each layer is
locally finite. Put
$$
D_n(x)=\bigcap\{B:x\in B\in\bigcup_{i\le n}\mathcal B_i\},
$$
with the empty intersection taken to be $X$. These sets decrease
and every neighbourhood of $x$ contains one.

For fixed $n$ the family of distinct sets $D_n(x)$ is locally finite.
Indeed, take a neighbourhood meeting only finitely many members of
the first $n+1$ layers. Every intersection meeting it uses only these
members, so there are only finitely many possibilities.

The closures of this family are still locally finite. Thus the union
$C_n$ of the closures disjoint from $S$ is closed. Each $x\notin S$
lies in some $C_n$ by the test. Hence
$S=\bigcap_n(X\setminus C_n)$. $\blacksquare$

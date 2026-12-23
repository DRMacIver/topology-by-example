---
name: A pairing of the Pixley–Roy space of the line
status: lean
lean: TopologyByExample.PairedPixleyRoy.exists_pairing
order: 1
---
## Statement

Let $Z$ be the [Pixley–Roy space of the real line](../../pixley-roy-line/index.md). There is a map $\sigma:Z\to Z$ with $\sigma\circ\sigma=\mathrm{id}$ such that for all nonempty open $U,V\subseteq Z$ and every countable $D\subseteq Z$ there is a $z\in U\setminus D$ with $\sigma(z)\in V$.

## Proof

The space $Z$ has $\mathfrak c$ points and is [first countable](../../pixley-roy-line/first-countable.md). So it has a base $\mathcal B$ of $\mathfrak c$ nonempty sets, for which we take the sets $[F,O]$ where $O$ is the set of all real numbers with distance less than $1/(n+1)$ from $F$. Each of these sets has $\mathfrak c$ points, since it contains the different points $F\cup\{t\}$ for all $t$ in the uncountable open set $O\setminus F$, which has $\mathfrak c$ elements.

The set $I=\mathcal B\times\mathcal B\times\mathbb R$ has cardinality $\mathfrak c$. Well-order it so that every element has fewer than $\mathfrak c$ predecessors. By recursion we choose for each $i=(B,C,r)\in I$ two different points $a_i\in B$ and $b_i\in C$ that are also different from all $a_j$ and $b_j$ with $j<i$. This is possible because fewer than $\mathfrak c$ points are excluded. Let $\sigma(a_i)=b_i$ and $\sigma(b_i)=a_i$ for all $i$, and let $\sigma(z)=z$ for all other $z$.

Given $U$, $V$ and $D$, choose $B,C\in\mathcal B$ with $B\subseteq U$ and $C\subseteq V$. The points $a_{(B,C,r)}$ with $r\in\mathbb R$ are different from each other. So one of them is not in $D$. It is in $B\subseteq U$, and its image $b_{(B,C,r)}$ under $\sigma$ is in $C\subseteq V$. $\blacksquare$

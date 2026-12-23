---
name: A pairing of the points of the plane
status: lean
lean: TopologyByExample.Paired.exists_countable_pairing
order: 1
---
## Statement

Let $Z$ be the plane. There is a map $\sigma:Z\to Z$ with $\sigma\circ\sigma=\mathrm{id}$ that moves only countably many points, such that for all nonempty open $U,V\subseteq Z$ there is a $z\in U$ with $\sigma(z)\in V$. Such a map is used in the definition of the [space of pairs](../index.md).

## Proof

Let $\mathcal B$ be a countable base of $Z$ without the empty set, and enumerate $\mathcal B\times\mathcal B$ as $(U_0,V_0),(U_1,V_1),\dots$ All members of $\mathcal B$ are infinite. So we can choose, one after another, points $a_n\in U_n$ and $b_n\in V_n$ that are all different from each other. Let $\sigma$ interchange $a_n$ and $b_n$ for every $n$ and fix all other points. If $U,V\subseteq Z$ are open and nonempty, there is an $n$ with $U_n\subseteq U$ and $V_n\subseteq V$, and then $a_n\in U$ and $\sigma(a_n)\in V$. $\blacksquare$

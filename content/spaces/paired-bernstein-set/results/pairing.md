---
name: A pairing of a Bernstein set
status: lean
lean: TopologyByExample.PairedBernstein.countable_moved
order: 1
---
## Statement

Let $Z\subseteq\mathbb R$ be the Bernstein set from which the [space of pairs](../index.md) is formed. There is a map $\sigma:Z\to Z$ with $\sigma\circ\sigma=\mathrm{id}$ that moves only countably many points, such that for all nonempty open $U,V\subseteq Z$ there is a $z\in U$ with $\sigma(z)\in V$.

## Proof

*Claim 1: if $I$ is a nonempty open interval and $O_0,O_1,\dots$ are dense open subsets of $\mathbb R$, then $Z$ meets $I\cap\bigcap_nO_n$.* For every finite sequence $s$ of zeros and ones we choose a nondegenerate compact interval $J_s$ such that $J_\emptyset\subseteq I$ and such that $J_{s^\frown0}$ and $J_{s^\frown1}$ are disjoint subsets of $J_s\cap O_{|s|}$. This is possible because $O_{|s|}$ is open and dense. Let $K$ be the set of all real numbers that lie in $\bigcup_{|s|=n}J_s$ for every $n$. It is closed, and it is contained in $I\cap\bigcap_nO_n$. Each infinite sequence of zeros and ones gives a decreasing sequence of intervals $J_s$ with a common point in $K$, and different sequences give different points. So $K$ is uncountable, and $Z$ meets $K$.

*Claim 2: $Z$ is dense in $\mathbb R$, it has no isolated point, and it is a [Baire space](../../../properties/baire.md).* Claim 1 with $O_n=\mathbb R$ shows that $Z$ is dense. With $O_n=\mathbb R\setminus\{z\}$ it shows that every open interval around a point $z\in Z$ contains another point of $Z$. Now let $G_0,G_1,\dots$ be dense open subsets of $Z$. Then $G_n=Z\cap O_n$ for an open set $O_n\subseteq\mathbb R$. The set $G_n$ is dense in $Z$ and hence in $\mathbb R$, so $O_n$ is dense in $\mathbb R$. By Claim 1 every nonempty open interval contains a point of $Z\cap\bigcap_nO_n=\bigcap_nG_n$. So $\bigcap_nG_n$ is dense in $Z$.

*Construction of $\sigma$.* Let $\mathcal B$ be a countable base of $Z$ without the empty set, and enumerate $\mathcal B\times\mathcal B$ as $(U_0,V_0),(U_1,V_1),\dots$ All members of $\mathcal B$ are infinite, since $Z$ has no isolated point. So we can choose, one after another, points $a_n\in U_n$ and $b_n\in V_n$ that are all different from each other. Let $\sigma$ interchange $a_n$ and $b_n$ for every $n$ and fix all other points. If $U,V\subseteq Z$ are open and nonempty, there is an $n$ with $U_n\subseteq U$ and $V_n\subseteq V$, and then $a_n\in U$ and $\sigma(a_n)\in V$. $\blacksquare$

---
name: Generating submonoids of countably compact groups are dense
kind: general
status: lean
lean: TopologyByExample.CountablyCompactGroup.dense_submonoid
concerns:
  properties: [countably-compact, admits-topological-group-structure]
---
## Statement

Let $G$ be a [countably compact](../properties/countably-compact.md) abelian topological group, written additively, and let $S\subseteq G$ be a submonoid such that every element of $G$ is a difference of two elements of $S$. Then $S$ is dense in $G$.

## Proof

*Recurrence.* We show that for $t\in G$ and a neighbourhood $N$ of $0$ there is $m\ge1$ with $mt\in N$. By countable compactness the sequence $(nt)_{n\in\mathbb N}$ has a cluster point $a$. Choose a neighbourhood $V$ of $a$ with $V-V\subseteq N$. There are $n<k$ with $nt,kt\in V$, and $m=k-n$ satisfies $mt=kt-nt\in N$.

*Density.* Let $W$ be a neighbourhood of $z\in G$. Write $z=s-t$ with $s,t\in S$. The set $\{x:z+x\in W\}$ is a neighbourhood of $0$, so it contains $mt$ for some $m\ge1$. Then $s+(m-1)t=z+mt$ belongs to $W$ and to $S$. $\blacksquare$

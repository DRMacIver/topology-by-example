---
name: Exchanging two points
order: 3
status: lean
lean: TopologyByExample.RigidSplit.translations_and_exchanges
---
## Statement

For $g\in G$ let $T_g\colon S\to S$ be the *translation* $T_g(x,s)=(x+g,s')$ with $s'(a)=s(a+g)$ for $a\in G$. It is a homeomorphism with $T_g\circ T_g=\mathrm{id}$.

Let $p\neq q$ be points of $S$ with neighbourhoods $U$ and $V$, and let $N\subseteq X$ be countable. There is a homeomorphism $h$ of $S$ with $h(p)=q$, $h(q)=p$ and $h\circ h=\mathrm{id}$ and the following properties for every $x\in S$ with $h(x)\neq x$.

1. Either $x\in U$ and $h(x)\in V$, or $x\in V$ and $h(x)\in U$.
2. If $x\notin\{p,q\}$, then $\pi(h(x))=\pi(x)+a$ for some $a\in X\setminus N$.

In particular, $S$ has [small exchanges](../../../theorems/small-exchanges-strongly-2-homogeneous.md), and it is homogeneous.

## Proof

If $(x,s)\in S$ and $a\in G$ with $a\ne x+g$, then $s'(a)=s(a+g)=\sigma(x+g+a)$. So $T_g(x,s)\in S$. The map $T_g$ is continuous, and it is its own inverse since $g+g=0$.

Let $(A_n)$ and $(B_n)$ be the sequences of cylinders for $p$ and $q$ in the theorem on [convergent sets](convergent-sets.md). Both $A_n$ and $B_n$ are cylinders of length $n+2$. By the first property of the [rigid subgroup](rigid-subgroup.md) there is a $g_n\in G\setminus N$ whose first $n+2$ terms are the sums of the corresponding terms for $A_n$ and $B_n$. Then $T_{g_n}$ exchanges $A_n$ and $B_n$.

Choose $m$ such that $A_m^*\subseteq U$ and $B_m^*\subseteq V$ are disjoint. Let $h$ exchange $p$ and $q$, agree with $T_{g_n}$ on $A_n\cup B_n$ for $n\ge m$ and fix all other points. Then $h\circ h=\mathrm{id}$. The map $h$ is continuous at the points of the open sets $A_n$ and $B_n$ and at the points of the open complement of $A_m^*\cup B_m^*$. Since it maps $A_k^*$ onto $B_k^*$ and $B_k^*$ onto $A_k^*$
for all $k\ge m$, it is continuous at $p$ and $q$. $\blacksquare$

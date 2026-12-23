---
name: Finite powers of Menger filters
kind: general
concerns:
  properties: [menger]
status: lean
lean: TopologyByExample.GapFilter.Menger.power
---
## Statement

Let $\mathcal F$ be a filter on $\mathbb N$. Suppose that for all families $\mathcal P_0,\mathcal P_1,\dots$ of finite
subsets of $\mathbb N$, such that each $A\in\mathcal F$ contains a member of each $\mathcal P_n$, there are finite
$\mathcal R_n\subseteq\mathcal P_n$ such that each $A\in\mathcal F$ contains a member of some $\mathcal R_n$. Then every
finite power of $\mathcal F$, as a subspace of the Cantor space $2^{\mathbb N}$, is [Menger](../properties/menger.md).

## Proof

Fix $k$ and open covers $\mathcal U_0,\mathcal U_1,\dots$ of $\mathcal F^k$. For $s\subseteq\mathbb N$ put
$$
[s]=\{(B_1,\dots,B_k)\in(2^{\mathbb N})^k:s\subseteq B_j\text{ for all }j\},
$$
a closed and hence compact set. Let $\mathcal P_n$ be the set of finite $s\subseteq\mathbb N$ such that
$[s]\cap\mathcal F^k$ is covered by finitely many members of $\mathcal U_n$.

Let $A\in\mathcal F$. As $\mathcal F$ is closed under supersets, $[A]\subseteq\mathcal F^k$. So finitely many members of
$\mathcal U_n$ cover $[A]$. Let $W$ be an open subset of $(2^{\mathbb N})^k$ whose trace on $\mathcal F^k$ is their union. The
sets $[A\cap\{0,\dots,m-1\}]$ are compact and decrease to $[A]\subseteq W$. Hence one of them is contained in $W$, and
$A\cap\{0,\dots,m-1\}$ is a member of $\mathcal P_n$ contained in $A$.

Take finite $\mathcal R_n\subseteq\mathcal P_n$ as in the hypothesis. For each $s\in\mathcal R_n$ choose finitely many members
of $\mathcal U_n$ covering $[s]\cap\mathcal F^k$, and let $\mathcal V_n$ be the finite set of all those chosen for the
members of $\mathcal R_n$. Let $(B_1,\dots,B_k)\in\mathcal F^k$. The set $B_1\cap\dots\cap B_k$ belongs to $\mathcal F$, so it
contains some $s\in\mathcal R_n$ for some $n$. Then $(B_1,\dots,B_k)\in[s]$ lies in a member of $\mathcal V_n$. (For $k=0$ use
$\mathbb N$ in place of the intersection.) $\blacksquare$

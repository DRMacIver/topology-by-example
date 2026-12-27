---
name: Neighbourhoods from the projection
order: 5
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.nhds_eq
---
## Statement

Suppose compact residuals are closed. Put $W_y=E$ for $y\in Z$
and $W_{p_n}=P_n=(Z\setminus\{o\})\cup T_n$.
A neighbourhood basis at $y$ consists of the sets
$$
W_y\cap\pi^{-1}V,\qquad V\text{ an open neighbourhood of }\pi(y).
$$

## Proof

Each $W_y$ is [open](order.md), and $\pi$ is
[continuous](kernel.md). Let $U\cup A$ be any open neighbourhood
of $y$. At an old point take $V=U$ since $o\in U$ forces $A=T_0$.
At $p_n$ take $V=U\cup\{o\}$, open by the hypothesis on residuals.
The intersection with $P_n$ removes $o$ and all levels below $n$,
leaving a subset of $U\cup A$. $\blacksquare$

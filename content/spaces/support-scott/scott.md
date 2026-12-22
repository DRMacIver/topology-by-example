---
value: true
status: lean
lean: instance
---
Every open set is [Scott open](../../glossary/scott-topology.md)
by the [$d$-space property](d-space.md). Conversely, suppose a Scott
open set $U$ contains $p$ but no $B_j(p)$. Choose $z_j\in B_j(p)\setminus U$.
The neighbourhoods decrease, so $g_n(p,z)$ is admissible for every $n$.
These points form an increasing chain with supremum $p$, by the
[chain limit](results/chain-limit.md) and the [order formula](results/order.md).
Hence some $g_n(p,z)$ belongs to $U$. But $z_n\in S(g_n(p,z))$, so
upperness gives $z_n\in U$, a contradiction. $\blacksquare$

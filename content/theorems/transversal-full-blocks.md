---
name: 'Grouping finitely many rows preserves full selection'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.HasFull.blocks
---
## Statement

Let $(S_i)$ be a [converging array](alpha-triple-tails.md) at $x$.
The rows may overlap. Suppose that whenever $T_i\subseteq S_i$ is
infinite for every $i$, one set converging to $x$ meets every $T_i$.

For any sequence $(F_n)$ of pairwise disjoint nonempty finite sets
of indices, the same assertion holds for the rows
$$
 U_n=\bigcup_{i\in F_n}S_i.
$$

## Proof

Each $U_n$ is countably infinite and converges to $x$, since a
neighbourhood of $x$ misses only finitely many points in each of
the finitely many rows used.

Take infinite $V_n\subseteq U_n$. For each $n$ some $i_n\in F_n$
has $V_n\cap S_{i_n}$ infinite, since finitely many such
intersections cover $V_n$. The $i_n$ are distinct by disjointness
of the blocks. Put $T_{i_n}=V_n\cap S_{i_n}$ and keep
$T_i=S_i$ at all unused indices. A set converging to $x$ that
meets every $T_i$ then meets every $V_n$. $\blacksquare$

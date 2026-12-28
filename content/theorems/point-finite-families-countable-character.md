---
name: 'Point-finite families at points of countable character'
kind: general
concerns: {properties: [regular, first-countable]}
status: lean
lean: TopologyByExample.WeakProduct.countable_markers
---
## Statement

Let $p$ have a countable neighbourhood base in a
[regular](../properties/regular.md) space $Y$. There is a
point-finite sequence of open sets $P_n$ such that
$p\notin\overline{P_n}$ for all $n$ and every neighbourhood of $p$
has complement covered by finitely many $P_n$.

## Proof

Take a countable open neighbourhood base $(U_n)_{n\in\mathbb N}$
at $p$, with repetitions if necessary. Choose closed
neighbourhoods $W_n\subseteq U_n$ by regularity. Put
$$
   P_n=\left(\bigcap_{m<n}U_m\right)\setminus W_n.
$$
Each $P_n$ is open and disjoint from a neighbourhood of $p$.
If $y\notin U_k$, then $y\in P_m$ for the first $m$ with
$y\notin U_m$, and $y$ misses all $P_n$ with $n>k$. This gives
the finite cover of $Y\setminus U_k$. A point belonging to every
$U_k$ also belongs to every $W_n$, so belongs to no $P_n$. $\blacksquare$

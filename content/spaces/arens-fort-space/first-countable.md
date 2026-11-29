---
value: false
status: lean
lean: TopologyByExample.ArensFort.not_firstCountableTopology
---
## Proof

We show that $p$ has no countable neighbourhood base. Let $U_1, U_2, \dots$ be
open sets containing $p$. For each $k$, all but finitely many columns $C_m$
meet $U_k$ in a cofinite (so infinite) set. Choose $m_1 < m_2 < \cdots$, all
$\ge 1$, such that $U_k \cap C_{m_k}$ is infinite, and a point
$x_k \in U_k \cap C_{m_k}$. Let $V = X \setminus \{x_1, x_2, \dots\}$. Then
$p \in V$ (no $x_k$ lies in column $0$), and each column misses at most one
point of $V$, as the $m_k$ are distinct; so $V$ is open. But
$x_k \in U_k \setminus V$, so no $U_k$ is contained in $V$. Hence
$\{U_k\}$ is not a neighbourhood base at $p$. $\blacksquare$

It follows that $X$ is not second countable and not metrizable (derived).

The Lean proof takes another route: no sequence of points other than $p$
converges to $p$, although $p$ lies in the closure of $X \setminus \{p\}$; so
$X$ is not sequential, while every first countable space is.

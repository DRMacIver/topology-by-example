---
value: false
status: lean
lean: TopologyByExample.ArensFort.not_firstCountableTopology
---
## Proof

We show that $p$ has no countable neighbourhood base. If $N_1, N_2, \dots$
were one, their interiors would be a countable neighbourhood base at $p$
consisting of open sets: each interior contains $p$, and $N_k \subseteq V$
implies that the interior of $N_k$ lies in $V$. So it suffices to show that no
countable family $U_1, U_2, \dots$ of open sets containing $p$ is a
neighbourhood base at $p$.

Fix $k$. Since $p \in U_k$, the set $C_m \setminus U_k$ is finite for all but
finitely many $m$; so $U_k \cap C_m$ is cofinite, and in particular infinite,
in $C_m$ for all but finitely many $m$. Hence we can choose integers
$1 \le m_1 < m_2 < \cdots$ such that $U_k \cap C_{m_k}$ is infinite, and then
points $x_k \in U_k \cap C_{m_k}$.

Let $V = X \setminus \{x_1, x_2, \dots\}$. No $x_k$ lies in column $C_0$, so
$p \in V$. The $m_k$ are distinct, so each column contains at most one of the
$x_k$, and therefore $C_m \setminus V$ is finite for every $m$. Hence $V$ is
open. But $x_k \in U_k \setminus V$ for every $k$, so no $U_k$ is contained in
$V$. Thus $V$ is a neighbourhood of $p$ that contains none of the $U_k$.
$\blacksquare$

It follows that the space is not second countable and not metrizable, since
[second countable spaces are first countable](../../theorems/second-countable-implies-first-countable.md)
and [metrizable spaces are first countable](../../theorems/metrizable-implies-first-countable.md).

Alternatively, the point $p$ is not isolated, since $\{p\}$ is not open:
$C_m \setminus \{p\} = C_m$ is infinite for every $m \ge 1$. So $p$ lies in the
closure of $X \setminus \{p\}$. If the space were first countable, it would be
[Fréchet–Urysohn](../../properties/frechet-urysohn.md), since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md),
and some sequence of points of $X \setminus \{p\}$ would converge to $p$. But
[no sequence of points other than $p$ converges to $p$](results/no-sequence-converges-to-p.md).

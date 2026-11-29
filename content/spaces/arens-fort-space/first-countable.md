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

Alternatively, no sequence $x_1, x_2, \dots$ of points other than $p$
converges to $p$, whereas in a first countable space every non-isolated point
is such a limit: for a countable neighbourhood base $N_1, N_2, \dots$ at $p$,
choose $x_k \ne p$ in $N_1 \cap \dots \cap N_k$. Here $p$ is not isolated:
$\{p\}$ is not open, since it misses every point of each column $C_m$,
$m \ge 1$. To see that $x_k \not\to p$, let $T$
be the set of points $x_k$. We find an open $V \ni p$ outside which $x_k$
lies for infinitely many $k$.
- If $T$ is finite, let $V = X \setminus T$.
- If $T$ meets infinitely many columns, choose a set $T' \subseteq T$ with
  exactly one point in each of infinitely many columns, and let
  $V = X \setminus T'$.
- Otherwise $T \cap C_m$ is infinite for some $m$; let
  $V = X \setminus (T \cap C_m)$.

In each case $V$ contains $p$, and $C_n \setminus V$ is finite for all but at
most one $n$, so $V$ is open. In the first case no $x_k$ lies in $V$; in the
other two, $X \setminus V$ is an infinite set of terms, each equal to $x_k$ for
some $k$, so infinitely many $x_k$ lie outside $V$.

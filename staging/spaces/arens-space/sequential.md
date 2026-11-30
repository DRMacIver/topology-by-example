---
value: true
status: lean
lean: TopologyByExample.ArensSpace.instSequentialSpace
---
Let $A \subseteq X$ be sequentially closed: it contains the limit of every
convergent sequence of points of $A$. We show that $X \setminus A$ is open.

*If $y_m \notin A$, then only finitely many $x_{m,n}$ lie in $A$.* Otherwise list
the infinitely many $n$ with $x_{m,n} \in A$ without repetition as
$n_0, n_1, \dots$. The sequence $x_{m,n_k}$ converges to $y_m$: an open set
containing $y_m$ contains all but finitely many $x_{m,n}$, so all but finitely many
terms of the sequence, the $n_k$ being distinct. So $y_m \in A$, a contradiction.

*If $z \notin A$, then only finitely many $y_m$ lie in $A$.* Otherwise list the
infinitely many $m$ with $y_m \in A$ without repetition as $m_0, m_1, \dots$. In the
same way the sequence $y_{m_k}$ converges to $z$, so $z \in A$, a contradiction.

These are exactly the conditions for $X \setminus A$ to be open. $\blacksquare$

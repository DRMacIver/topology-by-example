---
name: A compact target and its diagonal pairs
status: lean
lean: TopologyByExample.MarkedScottSum.finite_diagonal
order: 6
---
## Statement

Every compact $K\subseteq X_A$ is contained in an open set $U$ for
which only finitely many $a\in A$ have both copies of $\{a\}$ in $U$.

## Proof

The traces $K_P$ and $K_Q$ of $K$ in the two clopen summands are
compact. For each $a\in A$ choose $k(a)$ by
[uniform isolation](uniform-isolation.md) on $K_P$. Put
$V_a=A\cap[a]_{k(a)}$.

Each $D\in K_Q$ is compact in $A$, so lies in some finite union of
the $V_a$. The boxes of these finite unions form a directed open cover
of $K_Q$. Thus some finite $F\subseteq A$ gives
$$
K_Q\subseteq \square \bigg(\bigcup_{a\in F}V_a\bigg).
$$
If $K_Q$ is empty take $F=\varnothing$.

Use this box in $Q_A$ and in $P_A$ use the supports avoiding all the
punctured cylinders $[a]_{k(a)}\setminus\{a\}$ for $a\in F$.
The latter form an open set by the [avoidance argument](uniform-isolation.md).
Together these sets give an open neighbourhood of $K$. If the right
copy of $\{b\}$ lies in it then $b\in V_a$ for some $a\in F$. The
left copy can also lie in it only if $b=a$. $\blacksquare$

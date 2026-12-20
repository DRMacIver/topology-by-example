---
value: true
status: lean
lean: TopologyByExample.Coloured.sigmaRelative
---
We show that finitely many members of any open cover suffice to
cover $I$. For each point $x$ choose a cover member $U_x$ containing
it. The complement of $U_{p_0}$ is countable, since there are only
countably many points $p_n$ and an uncountable subset of $I$ would
meet some [support of colour zero](index.md) in infinitely many points.
Take a sequence $(y_j)$ whose range contains this complement, using
$p_0$ to fill any unused places.

Suppose no finite subfamily covers $I$. For each $m$ choose
$$
x_m\in I\setminus\left(U_{p_0}\cup\bigcup_{j<m}U_{y_j}\right).
$$
Then every point has a neighbourhood eventually avoided by $(x_m)$.
At a point of $U_{p_0}$ use that set, and elsewhere use $U_{y_j}$
at the corresponding entry.

The range $B$ of the sequence meets every $A_i$ in a finite set.
Indeed a neighbourhood of $p_{t_i}$ eventually avoided by the
sequence contains all but finitely many points of $A_i$. Since $B$
is countable, the [covering condition on the supports](index.md)
with colour bound zero gives a finite union of supports containing
all but finitely many points of $B$. Each of these supports meets
$B$ in a finite set, so $B$ itself is finite. This contradicts the
eventual avoidance of each point of $B$.

For each $n$ one further member covers $p_n$. Hence the sets
$I\cup\{p_n\}$ give the required countable cover. $\blacksquare$

In particular the fan is
[Markov Menger](../../theorems/sigma-relatively-compact-implies-markov-menger.md).

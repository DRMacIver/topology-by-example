---
value: false
status: lean
lean: TopologyByExample.ModifiedFort.not_firstCountableTopology
---
Suppose that $\infty_1$ has a countable neighbourhood base $\mathcal{W}$. Each $W \in \mathcal{W}$
contains an open set containing $\infty_1$, so it contains all but finitely many points of $N$:
the set $F_W$ of points of $N$ not in $W$ is finite. The union $F$ of the sets $F_W$,
$W \in \mathcal{W}$, is countable, and $N$ is uncountable, so there is a point $x \in N$ with
$x \notin F$. The complement of $\{x\}$ is an open set containing $\infty_1$, since it contains
all points of $N$ but one, so it contains some $W \in \mathcal{W}$. Then $x \notin W$, so
$x \in F_W \subseteq F$, a contradiction. $\blacksquare$

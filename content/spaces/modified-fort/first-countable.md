---
value: false
status: lean
lean: TopologyByExample.ModifiedFort.not_firstCountableTopology
---
Suppose that $\infty_1$ has a countable neighbourhood base $W_0, W_1, \dots$. Each $W_n$ contains
an open set containing $\infty_1$, so it contains all but finitely many reals: the set $F_n$ of
reals not in $W_n$ is finite. The union $F = \bigcup_n F_n$ is countable, so there is a real
$x \notin F$. The complement of $\{x\}$ is an open set containing $\infty_1$, since it contains all
reals but one, so it contains some $W_n$. Then $x \notin W_n$, so $x \in F_n \subseteq F$, a
contradiction. $\blacksquare$

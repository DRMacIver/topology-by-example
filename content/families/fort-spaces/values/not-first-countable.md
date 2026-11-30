---
property: first-countable
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.FortSpaces.not_firstCountableTopology
---
Suppose that $\infty$ has a countable neighbourhood base $W_0, W_1, \dots$. Each $W_n$
contains an open set containing $\infty$, so the complement $F_n = X \setminus W_n$
is finite. The union $F = \bigcup_n F_n$ is countable, and $X$ is uncountable, so
there is a point $x \in X \setminus F$. The set $\{\infty\} \cup (X \setminus \{x\})$ is
an open set containing $\infty$, so it contains some $W_n$. Then $x \notin W_n$, so
$x \in F_n \subseteq F$, a contradiction. $\blacksquare$

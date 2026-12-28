---
value: false
status: lean
lean: TopologyByExample.RowIncidence.Bounded.not_metacompact
---
Take any choice of finite sets $f(i)\subseteq\mathbb N$ in the
[point-finite refinement criterion](../../theorems/row-incidence-covers.md).
The sets
$$
E_n=\{i\in I:f(i)\subseteq [0,n)\}
$$
cover $I$. Since $I$ is uncountable by the diagonal argument,
some $E_n$ is uncountable. Choose a countably infinite $C\subseteq E_n$.
Then $t=C\times[0,n)$ is a test, since $H_0(t)\subseteq C$ and
$H_n(t)=\varnothing$. We have $C\subseteq S_f(t)$, so this choice
of $f$ fails the criterion. $\blacksquare$

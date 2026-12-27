---
value: false
status: lean
lean: TopologyByExample.RowIncidence.Bounded.not_metaLindelof
---
Given finite sets $f(i)\subseteq\mathbb N$ as in the
[point-countable refinement criterion](../../theorems/row-incidence-covers.md),
put
$$
E_n=\{i\in I:f(i)\subseteq [0,n)\}.
$$
These sets cover $I$, which is uncountable by the diagonal argument.
Choose $n$ with $E_n$ uncountable. The rectangle $t=E_n\times[0,n)$
is a test since $H_n(t)=\varnothing$. It contains $\{i\}\times f(i)$
for every $i\in E_n$. Thus $S_f(t)$ is uncountable and no choice of
$f$ can meet the criterion. $\blacksquare$

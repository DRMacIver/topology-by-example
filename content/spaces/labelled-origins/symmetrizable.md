---
value: true
status: lean
lean: TopologyByExample.Alpha.LabelledOrigins.symmetrizable
---
Label each real $t$ by some $A_t\in\mathcal I$ so that every member
of $\mathcal I$ labels a dense set of reals, as for the
[line of limits](../labelled-limit-line/symmetrizable.md).

At level $n$ take intervals of radius $1/(n+1)$ within each line, and
join $(b,t)$ symmetrically to $(c,s)$ whenever
$$
c\in A_t,\qquad c\ge n,\qquad |s|<1/(n+1).
$$
These symmetric balls decrease to their centres, since the reverse pairs
at $(b,t)$ disappear once $n>b$.

*An open set contains a ball at each of its points.* At $(b,t)$ take
$n>b$ so large that the interval about $t$ fits, the interval of radius
$1/(n+1)$ about zero lies in the common interval for $A_t$, and $n$
exceeds the finitely many exceptional indices in $A_t$.

*A set containing a ball at each of its points is open.* Its traces are
open. If it is nonempty, some nonempty trace contains a real with label
$A$ for every $A\in\mathcal I$. The ball there supplies an interval about
zero contained in the trace on all but finitely many lines indexed
by $A$. $\blacksquare$

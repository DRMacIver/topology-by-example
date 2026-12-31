---
value: true
status: lean
lean: TopologyByExample.Alpha.LabelledLine.symmetrizable
---
Label each real $r$ by some $A_r\in\mathcal I$ so that every member
of $\mathcal I$ labels a dense set of reals. Such a labelling exists by
[transfinite recursion](../../theorems/alpha-symmetrizable-test.md),
since $|\mathcal I|\le\mathfrak c$.

At level $n$ take intervals of radius $1/(n+1)$ on the line and
singletons on $\mathbb N$, and add the symmetric pairs $(r,b)$ with
$b\in A_r$ and $b\ge n$. These symmetric balls decrease to their centres.

*An open set contains a ball at each of its points.* At $b\in\mathbb N$
take $n>b$. At a real $r$ take $n$ so large that the interval fits and
$n$ exceeds the finitely many points of $A_r$ outside the set.

*A set containing a ball at each of its points is open.* Its real trace
is open. If the trace is nonempty, it contains a real with label $A$ for
every $A\in\mathcal I$. The ball there puts all but finitely many points
of $A$ in the set. $\blacksquare$

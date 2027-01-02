---
property: symmetrizable
value: true
when: [small]
status: lean
lean: TopologyByExample.Alpha.LimitLine.symmetrizable
---
Use the [dense labelling construction](../../../theorems/alpha-symmetrizable-test.md).
Assign to each $r\in\mathbb R$ a set $A_r\in\mathcal I_x$ so that
each member of $\mathcal I_x$ occurs in every real open interval.
Take an injection $i\colon X\to\mathbb N$. Use the usual distance
on the line and distance one between distinct isolated points.
Put $d(r,a)=d(a,r)=1/(i(a)+1)$ for $a\in A_r$ and use one for the
other mixed pairs. Put $d(a,a)=0$ for $a\in X$.

The ball about $a\in X$ of radius $1/(i(a)+1)$ is a singleton.
For $r\in U\cap\mathbb R$ with $U$ open, choose $0<\varepsilon<1$
so that $(r-\varepsilon,r+\varepsilon)$ lies in $U\cap\mathbb R$
and $\varepsilon\le d(r,a)$ for the finitely many $a\in A_r\setminus U$.
Then $B_d(r,\varepsilon)\subseteq U$.

Conversely, a set
containing a ball about each of its points has open real trace.
If this trace is nonempty, it contains a point with each possible
label. The ball there contains all but finitely many points of
that label, since $i$ is injective. This gives the required
neighbourhood condition. $\blacksquare$

---
value: false
status: lean
lean: TopologyByExample.CopiesCoherence.not_coherentSpace
---
Write $X$ for the [Hofmann–Lawson space](../hofmann-lawson-space/index.md).
Fix a point $p=(x,t)\in X$ and put
$$
S=\{(x,u)\in X:u<t\}.
$$
This set is not compact. The open sets of points with second coordinate
less than $a$, for $0<a<t$, cover $S$. No finite subfamily covers it,
since the allowed heights in this fibre are either all the rationals
or all the irrationals in $(0,1)$, and both are dense.

Let $A=S\times\{0\}$ in the space of copies. For $i=1,2$ the set
$K_i=A\cup\{(p,i)\}$ is compact. Every open neighbourhood of $p$ in
$X$ contains $S$, by the lower-ray topology on the second coordinate.
Thus every basic neighbourhood of $(p,i)$ contains all but finitely
many points of $A$, giving a finite subcover of any open cover of $K_i$.

Both sets are saturated because the space is [T₁](t1.md).
Their intersection $A$ is not compact, since it projects continuously
onto $S$. $\blacksquare$

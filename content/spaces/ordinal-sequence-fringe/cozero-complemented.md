---
value: false
status: lean
lean: TopologyByExample.OrdinalSequenceFringe.not_cozeroComplemented
---
The union $U=F\times\mathbb N$ of the levels indexed by
natural numbers is cozero.
For instance, the function taking value $1/(n+1)$ on level $n$
and $0$ at the limit level is continuous by projection onto
$\alpha\mathbb N$.

Suppose $V$ were a disjoint cozero set with $U\cup V$ dense.
For each isolated ordinal $a$ the point $(a,\infty)$ is isolated,
so it lies in $V$. For each $a\in F$, the sequence $(a,n)$ in $U$
converges to $(a,\infty)$, so this point cannot belong to the open
set $V$.

Thus the trace of $V$ on the base would make the set of isolated
ordinals cozero in $\omega_1$. A cozero set is a countable union of
closed sets, obtained by bounding the absolute value of its defining
function away from zero. A closed subset of $\omega_1$ consisting of
isolated ordinals is finite, since an infinite one would have an
[accumulation point by countable compactness](../../theorems/countably-compact-implies-limit-point-compact.md),
necessarily in the set.
This would make the isolated ordinals countable, yet they include
all the successors below $\omega_1$. $\blacksquare$

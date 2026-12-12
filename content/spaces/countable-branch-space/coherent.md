---
value: false
status: lean
lean: TopologyByExample.CountableCoreExample.not_coherentSpace
---
## Proof

Fix a branch $B_K$, for example the one indexed by $K=\{x:h(x)<-1\}$.
Let $L$ be the set of its lower points. Each $L\cup\{u_n\}$ is compact.
Indeed, a basic neighbourhood of $u_n$ has cutoff above $t_K$ and cannot
delete $B_K$, so it contains all but finitely many points of $L$.

Since the space is [$T_1$](t1.md), all sets are saturated.
The compact saturated sets $L\cup\{u_0\}$ and $L\cup\{u_1\}$ intersect
in $L$, which is not compact. The lower rays with cutoffs below $t_K$
cover $L$ but no finite subfamily does. $\blacksquare$

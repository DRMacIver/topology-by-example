---
value: false
status: lean
lean: TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
---
## Proof

We show that $\infty$ has no countable neighbourhood base. Suppose that
$N_0, N_1, \dots$ is one. Each $N_i$ contains an open set
$\{\infty\} \cup (X \setminus K_i)$ with $K_i \subseteq X$ closed and compact.
Each $K_i$ contains only
[finitely many irrationals](../rational-sequence-topology/results/compact-sets-finitely-many-irrationals.md),
so the irrationals lying in some $K_i$ form a countable set. The set $P$ of
irrationals is [uncountable](../rational-sequence-topology/results/irrationals-closed-discrete.md),
so there is an irrational $y$ in no $K_i$.

The set $B(y, 0)$ is compact, since the
[basic neighbourhoods are compact](../rational-sequence-topology/results/basic-neighbourhoods-compact.md),
and [closed](../rational-sequence-topology/results/basic-neighbourhoods-clopen.md).
So $W = \{\infty\} \cup (X \setminus B(y, 0))$ is a neighbourhood of $\infty$,
and some $N_i$ lies in $W$. But $y \notin K_i$, so
$y \in X \setminus K_i \subseteq N_i \subseteq W$, whereas $y \in B(y, 0)$, so
$y \notin W$. This contradiction shows that $X^*$ is not first countable.
$\blacksquare$

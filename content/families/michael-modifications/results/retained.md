---
name: The retained subspace
order: 1
status: lean
lean: TopologyByExample.MichaelModification.closedEmbedding_keep
---
## Statement

The inclusion of $D$, with its original subspace topology from $X$,
is a closed embedding into $M(D,L)$.

## Proof

The trace on $D$ of each open set in $M(D,L)$ is open in $D$, since
every point of this trace has an ordinary relative neighbourhood
contained in it. Conversely every open set of $D$ has the form
$V\cap D$ with $V$ open in $X$, so is the trace on $D$ of the open
set $V\cap(D\cup L)$ in $M(D,L)$. The complement of $D$ in the
modification is a union of open singletons. $\blacksquare$

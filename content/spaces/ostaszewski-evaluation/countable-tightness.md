---
value: true
status: lean
lean: TopologyByExample.OstaszewskiEvaluation.tight
lean_proof: TopologyByExample.OstaszewskiEvaluation.tight required_pos_diamond
---
First consider $b\in\overline A$ in $B$. If $\pi(b)\in O$, the
[range of a convergent sequence](results/sequences.md) in $A$
suffices. Otherwise $b$ is the unique point over $\infty$. By
[countable tightness of $K$](../ostaszewski-compactification/index.md),
some countable $D\subseteq\pi(A)$ has $\infty\in\overline D$. Pick
one point of $A$ over each member of $D$. The closure of this countable
set in $B$ is [compact](compact.md), so its projection is closed in
$K$ and contains $\infty$. Thus the closure contains $b$.

This gives countable tightness of $B$, and
[doubling along the open set $S$](../../theorems/double-open-countable-tightness.md)
preserves it. $\blacksquare$

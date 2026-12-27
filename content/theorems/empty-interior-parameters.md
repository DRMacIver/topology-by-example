---
name: 'When empty interior is a Gδ condition'
kind: general
concerns: {properties: [second-countable]}
status: lean
lean: TopologyByExample.isGδ_setOf_empty_interior
---
## Statement

Let $S_x\subseteq Y$ for $x\in X$, where $Y$ is second countable.
Suppose $\{x:y\in S_x\}$ is closed for every $y\in Y$.
Then $\{x:\operatorname{int}S_x=\varnothing\}$ is a $G_\delta$ in $X$.

## Proof

Choose a countable base of nonempty open sets. For a basic set $V$,
the parameters satisfying $V\subseteq S_x$ form the intersection over
$y\in V$ of the given closed sets. The fibres with nonempty interior
are exactly those picked out by the union of these closed conditions
over the base. Take complements. $\blacksquare$

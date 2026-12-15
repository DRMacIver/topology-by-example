---
name: Compact intervals of levels
order: 4
status: lean
lean: TopologyByExample.EvaluationLevels.interval
---
## Statement

In the [space of evaluation levels](../index.md) each
$[b,a]\times Y$ is compact.

## Proof

Proceed by induction on $a$. A single level is compact, since its
inclusion from [the compact power](../../evaluation-power/compact.md)
is continuous. Empty intervals are compact, and the successor step
adds at most one level.

For $b<a$ with $a$ a limit, take finitely many members of an
open cover covering $Y_a$, and let $U$ be their union. At each point
$(a,y)$ take a neighbourhood $W_y$ and a bound $\beta_y<a$ as in the
[definition](../index.md). Finitely many $W_y$ cover $Y$.
Let $d$ be the maximum of the corresponding bounds. Every level
with $d<\alpha<a$ lies in $U$, since its assigned evaluation lies in
one of those neighbourhoods. Apply the induction hypothesis to
$[b,d]\times Y$. $\blacksquare$

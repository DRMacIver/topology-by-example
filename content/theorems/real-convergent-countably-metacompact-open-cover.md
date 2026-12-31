---
name: 'Real-convergent ultrafilters meet countable open covers on normal countably metacompact spaces'
kind: general
concerns:
  properties: [normal, countably-metacompact, realcompact]
status: lean
lean: TopologyByExample.DeltaSetSpace.meets_cover
---
## Statement

Let $p$ be an [ultrafilter](../glossary/filter-and-ultrafilter.md)
on a [normal](../properties/normal.md)
[countably metacompact](../properties/countably-metacompact.md)
space $X$. Suppose every continuous real-valued function on $X$
converges along $p$ to a real number. Then every countable open cover
of $X$ has a member in $p$.

## Proof

Otherwise take a countable open cover $(U_i)$ with no member in $p$.
The closed sets $F_n=X\setminus\bigcup_{i\le n} U_i$ belong to $p$
and decrease to the empty set. By countable metacompactness, take
open $V_n\supseteq F_n$ with empty intersection. By Urysohn's lemma
there is a continuous $f_n:X\to[0,1]$ vanishing on $F_n$ and equal to
$1$ outside $V_n$.

The continuous map $g=(f_n):X\to\mathbb R^{\mathbb N}$ tends to
zero along $p$, coordinate by coordinate. Yet it never takes the
value zero. For a metric $d$ inducing the product topology,
$x\mapsto 1/d(g(x),0)$ is continuous with no finite limit along
$p$, a contradiction. $\blacksquare$

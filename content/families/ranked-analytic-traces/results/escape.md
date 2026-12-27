---
name: 'A sequence avoiding each copy eventually'
order: 46
status: lean
lean: TopologyByExample.RankedTrace.infinite_escape
---
## Statement

Let $x\notin A\subseteq\mathbb R$. If $x$ belongs to the ordinary
closure of $A\cap g[K]$ for infinitely many analytic diffeomorphisms
$g$, some sequence in $A$ tends to $x$ in the ordinary line and
eventually avoids each fixed copy $h[K]$.

## Proof

Take a sequence of distinct such motions and make the
[simultaneous choices](picks.md). Any copy visited infinitely often
would have the [limiting coefficients](recovery.md). This is precisely
the copy excluded by the last requirement except possibly where
$g_n=h$, which occurs at most once. $\blacksquare$

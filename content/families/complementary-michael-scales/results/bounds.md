---
name: 'Unbounded enumerations'
order: 8
status: lean
lean: TopologyByExample.MichaelScale.Pair.unbounded
---
## Statement

Neither family of enumerations has a common eventual upper bound.
In particular, the closed core $\mathrm{Fin}$ in either factor is
not a $G_\delta$ and the factor is nonmetrizable.

## Proof

If $g$ eventually dominated every $a\in A_i$, then
$\{n:g(n)<a(n)\}$ would be finite for all $a\in A_i$. This contradicts
the defining condition and uncountability. Apply the
[core criterion](../../michael-scale-powers/results/core.md) and the
[metric criterion](../../michael-scale-powers/results/metric.md). $\blacksquare$

---
name: 'Compactness is preserved and reflected'
order: 16
status: lean
lean: TopologyByExample.EscapingTraces.Data.compact_iff
---
## Statement

The extension $Y$ is [compact](../../../properties/compact.md)
if and only if $X$ is compact.

## Proof

*Sufficiency.* If $X$ is compact, every ultrafilter on it converges.
There are no escaping indices. From any open cover of $Y$ choose
finitely many members covering $X$. If they missed infinitely many
integers, those integers would have an
[accumulation point](accumulation.md), necessarily in $X$, which
is impossible. Finitely many more members suffice.

*Necessity.* The [copy of $X$](embedding.md) is closed. $\blacksquare$

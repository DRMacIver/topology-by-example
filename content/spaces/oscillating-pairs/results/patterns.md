---
name: Countably many initial segments
order: 3
status: lean
lean: TopologyByExample.OscillatingPairs.countable_initial
---
## Statement

For each $\delta<\omega_1$ the rows give only countably many
different functions on $[0,\delta]$.

## Proof

There are only countably many rows with index at most $\delta$.
At a later index $\beta$, the two rows have the same restriction.
This restriction is determined by the oscillation counts
$\operatorname{osc}(\alpha,\beta)$ for $\alpha\le\delta$.

The [countable projection argument for the two shifted Moore spaces](../../paired-moore/rothberger.md)
shows that there are only countably many such count patterns.
Indeed, at a limit ordinal $\delta$, a final interval below $\delta$
is handled by concatenating lower traces. The finite trace at
$\delta$ and the restriction of the coherent function to $[0,\delta)$
each have only countably many possibilities. The remaining earlier
interval is covered by induction, and the single entry at $\delta$
has countably many choices. At a successor one only appends one
entry. Applying the fixed rotations and colour map cannot increase
the number of patterns. $\blacksquare$

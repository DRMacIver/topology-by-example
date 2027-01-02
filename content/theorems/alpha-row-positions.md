---
name: 'A tall $F_\sigma$ ideal occupies the last two positions but misses the first under the Cohen trace hypothesis'
kind: general
concerns:
  properties: [countable, almost-discrete, t2, frechet-urysohn]
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.occupancy_positions
---
## Statement

Write $\mathrm{Fin}$ for the finite sets and $I$ for the
[block ideal $\mathrm{ED}_{\mathrm{fin}}$](alpha-row-blocks.md).
In ZFC the unique nonisolated point of a countable Hausdorff
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space
[displays](alpha-triple-tests.md) the triple
$$
 (\mathrm{Fin},I,I).
$$
Under the [Cohen trace hypothesis](../axioms/cohen-row-traces.md),
$I$ is [closed below $\mathfrak b$](alpha-row-closure.md)
but cannot occur as the first entry of the row ideals of any array,
even with overlapping rows.

## Proof

For the display, [the finite-set ideal in the first position](alpha-triple-graphs.md)
allows any nested pair of ideals in the last two. Take both equal
to $I$. For the second assertion, use the
[obstruction by positive selectors](alpha-row-blocks-cohen.md).
A positive selector for the defining partition would meet each
block at most once and hence belong to $I$.
With [the pseudointersection number equal to the continuum](alpha-row-blocks-optimal.md)
all three entries can instead be $I$. $\blacksquare$

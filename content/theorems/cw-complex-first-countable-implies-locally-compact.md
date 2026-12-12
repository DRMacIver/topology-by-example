---
name: First-countable CW-complexes are locally compact
kind: implication
hypotheses: [cw-complex, first-countable]
conclusion: locally-compact
status: lean
lean: TopologyByExample.CWComplexes.cw_firstCountable_locallyCompact
---
## Statement

Every [first-countable](../properties/first-countable.md) [CW-complex](../properties/cw-complex.md) is [locally compact](../properties/locally-compact.md).

## Proof

A compact set meets only finitely many open cells. Indeed, select
one point in each cell it meets, choosing the point in the compact
set. Each subset of the selected points meets every closed cell
in a finite set by closure-finiteness, so it is closed by the weak
topology. The selected points therefore form a closed discrete
subset of a compact set and must be finite.

Take a decreasing countable neighbourhood base $(U_n)$ at $x$.
If each $U_n$ met infinitely many open cells, we could choose
$x_n\in U_n$ in a cell different from all those previously chosen.
The sequence would converge to $x$, giving a compact set
$\{x\}\cup\{x_n:n\in\mathbb N\}$ meeting infinitely many open
cells. Hence some $U_n$ meets only finitely many open cells.
Their closures have compact union containing $U_n$, giving a
compact neighbourhood. The space is Hausdorff, so this implies
local compactness. $\blacksquare$

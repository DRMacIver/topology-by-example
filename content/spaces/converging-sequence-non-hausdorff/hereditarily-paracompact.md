---
value: true
status: lean
lean: TopologyByExample.ConvergingSequenceNonHausdorff.hereditarilyParacompact
---
Take any subspace $A$ and open cover of $A$. If $\infty\in A$,
choose a [tail neighbourhood](results/neighbourhoods-of-infinity.md)
whose trace on $A$ is contained in a cover member. Use this trace
as the first refinement set and discard the rows it covers.

Within each remaining row, cover the vertex and the compactifying
point, whenever present, by one cover member each restricted to
the row. Add all remaining uncovered points as open singletons.
The tail and the rows are open. Each point covered before adding
singletons has a neighbourhood meeting at most two refinement sets,
and each added singleton meets only itself. This proves local
finiteness even when $\infty\notin A$ and infinitely many rows were used. $\blacksquare$

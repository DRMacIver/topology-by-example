---
value: true
status: lean
lean: TopologyByExample.RadialMetric.finiteDimensional
---
Fix a finite open cover and choose one member containing the origin.
On each line through the origin the [metric is Euclidean](results/lines-euclidean.md),
so the line is isometric to a closed subspace of the
[finite-dimensional plane](../plane/finite-dimensional.md). If the
plane has dimension at most $n$, the restricted cover on each line
has an open shrinking of multiplicity at most $n+1$. Remove the origin from every set in each shrinking. The resulting
sets are open in the radial metric space, since a ball around a nonzero
point of radius smaller than its distance to the origin stays on its line.

For each original cover member, unite its shrunk sets from all the
lines. Every nonzero point lies on just one line, so the multiplicity
is still at most $n+1$. Restoring the chosen member in full covers the
origin and increases the multiplicity by at most one. $\blacksquare$

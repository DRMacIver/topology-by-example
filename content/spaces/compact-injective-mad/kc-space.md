---
value: true
status: lean
lean: TopologyByExample.InjectiveMAD.kcSpace
---
The space $X$ is sequential. If a set meets a block infinitely, a sequence of distinct points from the intersection converges to its label. Thus any sequentially closed set is closed by definition. Limits are unique. For an infinite range, choose a block meeting the range infinitely by maximality. Any point other than the label has a neighbourhood missing all other points of that block, by almost disjointness. Finite ranges cause no problem since singletons are closed. Hence $X$ is [KC](../../theorems/sequential-unique-sequential-limits-implies-kc.md).

A compact set missing infinity is now closed in the compactification. For a compact set containing infinity, intersect with the range and limit of any convergent sequence in $X$. The range with its limit is compact in $X$, hence closed in the compactification. The intersection is therefore compact, hence closed in $X$. Thus the trace is sequentially closed in $X$, hence closed there, as required. $\blacksquare$

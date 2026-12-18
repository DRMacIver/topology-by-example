---
value: true
status: lean
lean: TopologyByExample.ConvergingSequenceNonHausdorff.countableKNetwork
---
Use the [countable $k$-network of the compactified fan](../opc-sequential-fan/countable-k-network.md)
on each clopen copy $Y\times\{k\}$ and include the
[tail neighbourhoods](results/neighbourhoods-of-infinity.md)
of $\infty$. This is a countable family.

Given compact $K$ inside open $U$, if $\infty\in K$ choose a tail
contained in $U$ and remove it from $K$. The remainder is compact
and covered by the open copies, so it meets only finitely many copies.
If $\infty\notin K$ this already holds for $K$. The intersection with
each such copy is compact because the copy is closed. Use its
$k$-network to cover that intersection inside $U$ by finitely many
sets. Together with the chosen tail, if any, these suffice. $\blacksquare$

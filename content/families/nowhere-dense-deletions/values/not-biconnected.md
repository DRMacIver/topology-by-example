---
property: biconnected
value: false
when: [square]
status: lean
lean: TopologyByExample.ThinDeletion.square_partition
---
By [lifting a homeomorphism](../results/symmetries.md),
take $X=Y^2$ with $Y$ nontrivial, crowded, connected,
locally connected and Polish. Choose distinct $a,b\in Y$
and an open connected neighbourhood $U$ of $a$ with
$b\notin\overline U$. This is possible by first separating
$a$ and $b$ by open sets, then using local connectedness.

The rectangle $\overline{U\times U}$ is connected as the
closure of a connected set. Its complement is the
[connected grid](../../../theorems/connected-grid-of-fibres.md)
$$
  ((Y\setminus\overline U)\times Y)\cup
  (Y\times(Y\setminus\overline U)).
$$
Both parts [remain connected](../results/connected-over.md),
since the first is the closure of an open set and the second
is open. Each has at least two points since it contains a
nonempty open rectangle in a crowded space. $\blacksquare$

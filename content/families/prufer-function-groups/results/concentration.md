---
name: 'The failure of concentration on finite diagonals'
order: 5
status: lean
lean: TopologyByExample.PrueferFunction.no_large_family
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Theorems 6.2 and 6.5, pp. 30–31'
    note: 'The concentration condition suffices for a point-countable π-base and is necessary when all finite powers of the domain are Lindelöf.'
---
## Statement

There are no integers $n_m\ge 2$ and sets
$B_m\subseteq P_A^{n_m}\setminus\Delta_{n_m}(P_A)$
[concentrated around the corresponding finite diagonals](../../../theorems/cp-off-diagonal-concentration.md)
with $\sup_m|B_m|=|P_A|$. Here $\Delta_n$ consists of the tuples
with a repeated coordinate.

## Proof

The surface is [developable](../../prufer-surfaces/values/developable.md)
and [Hausdorff](../../prufer-surfaces/values/t2.md), so it has a
[$G_\delta$ diagonal](../../../theorems/developable-t0-implies-gdelta-diagonal.md).
Consequently [each $B_m$ is countable](../../../theorems/cp-off-diagonal-concentration.md).
Their cardinalities have supremum at most $\aleph_0$, whereas
[$|P_A|=\mathfrak c$](../../prufer-surfaces/values/cardinality-c.md).
$\blacksquare$

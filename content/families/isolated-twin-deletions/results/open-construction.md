---
name: 'Prescribed pair counts in an open subspace'
order: 20
status: lean
lean: TopologyByExample.IsolatedTwins.before_exists
---
## Statement

For every cardinal $\kappa\leq\mathfrak c$ there is a selective
open $K$ with $|A|=\kappa$, with $\mathfrak c$ isolated points
and with a discrete set of size $\mathfrak c$ in a separable
subspace.

## Proof

Take $A$ of size $\kappa$ inside the
[reserve](../../paired-cantor-patches/results/reserve.md),
which has size $\mathfrak c$. The lower points at all reserved
codes remain isolated. [Moving children](moving.md) before
forming the patches gives selectivity and an [open retained set](open.md).
The [lower markers](markers.md) give the required discrete set. $\blacksquare$

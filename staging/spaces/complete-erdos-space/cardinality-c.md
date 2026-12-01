---
value: true
status: lean
lean: TopologyByExample.CompleteErdos.cardinal_mk
---
## Proof

The space is nonempty, completely metrizable and has [no isolated points](results/no-isolated-points.md). The [Cantor injection theorem](../../theorems/perfect-complete-metric-cantor-injection.md) gives an injection from $\{0,1\}^{\mathbb N}$ into $E_c$, so $|E_c|\geq\mathfrak c$.

The space is second countable and Hausdorff. The [countable-base cardinal bound](../../theorems/second-countable-t0-cardinal-upper-bound.md) gives $|E_c|\leq\mathfrak c$. Thus equality holds. $\blacksquare$

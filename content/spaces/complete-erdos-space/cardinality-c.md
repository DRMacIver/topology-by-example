---
value: true
status: lean
lean: TopologyByExample.CompleteErdos.cardinal_mk
---
## Proof

The space $E_c$ is nonempty, [completely metrizable](completely-metrizable.md) and has [no isolated points](results/no-isolated-points.md). The [Cantor injection theorem](../../theorems/perfect-complete-metric-cantor-injection.md) gives an injection from $\{0, 1\}^{\mathbb{N}}$ into $E_c$, so $|E_c| \ge \mathfrak{c}$.

Because $E_c$ is [separable](separable.md) and metrizable, it is [second countable](../../theorems/separable-metrizable-implies-second-countable.md) and Hausdorff. The [countable-base cardinal bound](../../theorems/second-countable-t0-cardinal-upper-bound.md) gives $|E_c| \le \mathfrak{c}$. Thus $|E_c| = \mathfrak{c}$. $\blacksquare$

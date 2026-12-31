---
value: true
status: lean
lean: TopologyByExample.OrdinalTipTree.dispersion
---
## Proof

Height is continuous on every ray and constant on the tips.
At height $t<1$ a point is specified by the finitely many digits
whose splitting height is below $t$, so this level is finite.
Each of its subsets is closed, since it misses the tips and meets
each ray at most once. The remaining level is the totally
disconnected [space of tips](results/closed-tips.md).

Apply the [criterion using a dense set of countable levels](../../theorems/countable-dispersion-from-dense-levels.md).
Concretely one can delete all points of rational height less than
one. The image under height of any connected subset left over
cannot contain two distinct real numbers. $\blacksquare$

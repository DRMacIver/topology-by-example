---
name: Homotopy extension for a Lindelöf range in a Čech-complete target
kind: general
concerns: {properties: [normal, t1, lindelof, cech-complete]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_lindelof_range
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$
and $Y$ a [Čech-complete](../properties/cech-complete.md)
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
Put $I=[0,1]$. Every continuous map
$$
f:(A\times I)\cup(X\times\{0\})\longrightarrow Y
$$
with [Lindelöf](../properties/lindelof.md) image extends continuously
to $X\times I$.

## Proof

The image lies in a [Lindelöf Čech-complete subspace](lindelof-cech-complete-hull.md)
of $Y$. Factor $f$ through this subspace and use the
[homotopy extension theorem for such factors](normal-homotopy-lindelof-factor.md).
$\blacksquare$

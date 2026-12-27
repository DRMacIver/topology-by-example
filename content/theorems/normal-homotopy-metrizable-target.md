---
name: Homotopy extension for metrizable absolute neighbourhood retracts for normal spaces
kind: general
concerns: {properties: [normal, t1, metrizable, polish]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_metrizable
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$
and $Y$ a [metrizable](../properties/metrizable.md)
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
Put $I=[0,1]$. Every continuous map
$$
f:(A\times I)\cup(X\times\{0\})\longrightarrow Y
$$
extends continuously to $X\times I$.

## Proof

The retract property and metrizability imply that $Y$ is
[Polish](normal-anr-metrizable-polish.md). It is therefore Lindelöf
and [Čech complete](completely-metrizable-implies-cech-complete.md).
Apply the [homotopy extension theorem for such targets](normal-homotopy-lindelof-factor.md).
$\blacksquare$

---
name: Homotopy extension for targets with a Gδ diagonal
kind: general
concerns: {properties: [normal, t1, gdelta-diagonal, submetrizable]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_gdeltaDiagonal
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$.
Let $Y$ be an [absolute neighbourhood retract for normal spaces](normal-anr-extensor.md)
with a [Gδ diagonal](../properties/gdelta-diagonal.md).
For $I=[0,1]$, every continuous map
$$
f:(A\times I)\cup(X\times\{0\})\longrightarrow Y
$$
extends continuously to $X\times I$. In particular it suffices that
the absolute neighbourhood retract be
[submetrizable](../properties/submetrizable.md).

## Proof

The diagonal hypothesis makes $Y$ [Polish](normal-anr-gdelta-diagonal-polish.md).
The result follows from [homotopy extension for metrizable targets](normal-homotopy-metrizable-target.md).
A coarser metrizable topology already gives a
[Gδ diagonal](submetrizable-implies-gdelta-diagonal.md).
$\blacksquare$

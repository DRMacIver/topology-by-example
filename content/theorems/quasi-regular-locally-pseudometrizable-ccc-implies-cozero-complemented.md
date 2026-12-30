---
name: 'Cozero complements in quasi-regular locally pseudometrizable spaces with the countable chain condition'
kind: implication
hypotheses: [locally-pseudometrizable, quasi-regular, countable-chain-condition]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.HalfLineBridges.Functions.complemented_metric
---
## Statement

A [locally pseudometrizable](../properties/locally-pseudometrizable.md),
[quasi-regular](../properties/quasi-regular.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Pseudometrizable neighbourhoods are completely regular. For any cozero set $U$, the open set
$X\setminus\overline U$ therefore contains a
[dense cozero subset](quasi-regular-local-dense-cozero.md) $V$.
Then $U$ and $V$ are disjoint and $\overline{U\cup V}=X$.
$\blacksquare$

---
name: Every regular quasi-Polish space is Polish
kind: implication
hypotheses: [quasi-polish, regular]
conclusion: polish
status: lean
lean: TopologyByExample.QuasiPolishSpace.polish
---
## Statement

Every regular quasi-Polish space is Polish.

## Proof

The space is second countable and $T_0$, so regularity gives $T_2$ separation and [metrizability](regular-t2-second-countable-implies-metrizable.md). Its [convergent strategy](completely-quasi-metrizable-implies-convergently-strongly-choquet.md) wins the ordinary strong Choquet game, which gives [complete metrizability](metrizable-strongly-choquet-implies-completely-metrizable.md). A countable base gives separability. $\blacksquare$

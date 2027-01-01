---
name: Open images of quasi-Polish spaces
kind: general
status: lean
lean: TopologyByExample.QuasiPolishSpace.openImage
concerns:
  properties: [quasi-polish, t0]
---
## Statement

A continuous open surjection from a quasi-Polish space onto a $T_0$ space has quasi-Polish target.

## Proof

Images of a countable base form a countable base. The [convergent strategy](completely-quasi-metrizable-implies-convergently-strongly-choquet.md) [passes to the image](convergent-choquet-open-images.md), so the [game characterisation](second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md) applies. $\blacksquare$

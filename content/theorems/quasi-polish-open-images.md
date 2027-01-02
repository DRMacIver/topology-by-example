---
name: Open images of quasi-Polish spaces
kind: general
status: lean
lean: TopologyByExample.QuasiPolishSpace.openImage
concerns:
  properties: [quasi-polish, t0]
references:
  - {source: de-brecht-quasi-polish, locator: "Theorem 40", note: "the theorem"}
---
## Statement

The image of a [quasi-Polish](../properties/quasi-polish.md) space under a continuous open surjection onto a [$T_0$](../properties/t0.md) space is quasi-Polish.

## Proof

Images of a countable base form a countable base. The [convergent strategy](completely-quasi-metrizable-implies-convergently-strongly-choquet.md) [passes to the image](convergent-choquet-open-images.md), so the [game characterisation](second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md) applies. $\blacksquare$

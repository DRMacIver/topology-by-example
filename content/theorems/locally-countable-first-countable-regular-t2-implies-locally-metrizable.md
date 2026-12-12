---
name: Locally countable first countable regular Hausdorff spaces are locally metrizable
kind: implication
hypotheses: [locally-countable, first-countable, regular, t2]
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.LocallyMetrizableSpace.of_locally_countable
---
## Statement

Locally countable first countable regular Hausdorff spaces are locally metrizable.

## Proof

Take a countable neighbourhood of any point. It inherits first countability,
regularity and the Hausdorff property. Thus it is
[second countable](countable-first-countable-implies-second-countable.md) and hence
[metrizable](regular-t2-second-countable-implies-metrizable.md). $\blacksquare$

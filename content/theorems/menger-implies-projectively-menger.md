---
name: Every Menger space is projectively Menger
kind: implication
hypotheses: [menger]
conclusion: projectively-menger
status: lean
lean: TopologyByExample.ProjectivelyMenger.of_menger
---
## Statement

Every [Menger](../properties/menger.md) space is [projectively Menger](../properties/projectively-menger.md).

## Proof

Pull each open cover of a separable metrizable image back to the
domain and make finite selections there. For each selected preimage
choose a corresponding member of the original cover. The chosen sets
cover the image since their preimages cover the domain. $\blacksquare$

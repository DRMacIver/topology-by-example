---
name: Every Rothberger space is projectively Rothberger
kind: implication
hypotheses: [rothberger]
conclusion: projectively-rothberger
status: lean
lean: TopologyByExample.ProjectivelyRothberger.of_rothberger
---
## Statement

Every [Rothberger](../properties/rothberger.md) space is [projectively Rothberger](../properties/projectively-rothberger.md).

## Proof

Pull each open cover of the image back to the domain. Choose one
preimage from each cover so as to cover the domain, and take a
corresponding open set in the image at each step. These choices cover
the image. The empty image satisfies the condition directly. $\blacksquare$

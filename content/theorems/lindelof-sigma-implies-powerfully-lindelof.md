---
name: Lindelöf Σ-spaces are powerfully Lindelöf
kind: implication
hypotheses: [lindelof-sigma]
conclusion: powerfully-lindelof
status: lean
lean: TopologyByExample.LindelofSigma.powerful
---
## Statement

Every [Lindelöf Σ-space](../properties/lindelof-sigma.md) is [powerfully Lindelöf](../properties/powerfully-lindelof.md).

## Proof

Its [countable power is a Lindelöf Σ-space](countable-power-lindelof-sigma.md),
so is [Lindelöf](lindelof-sigma-implies-lindelof.md). $\blacksquare$

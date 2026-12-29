---
name: The Kolmogorov quotient of a σ-discrete space is σ-discrete
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.sigma-discrete, result.sigma-discrete]
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.kolmogorov
lean_proof: "fun h ↦ @TopologyByExample.SigmaDiscreteSpace.kolmogorov X t h"
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a
[σ-discrete](../properties/sigma-discrete.md) space is σ-discrete.

## Proof

Choose one representative from each class of indistinguishable
points. This gives a continuous injection from the quotient into
the original space, since each open set is a union of classes.
[Pull back the discrete cover](continuous-injection-sigma-discrete.md)
along this injection. $\blacksquare$

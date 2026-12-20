---
name: T₀ Toronto spaces failing T₁ are Alexandrov
kind: implication
hypotheses: [t0, toronto, ~t1]
conclusion: alexandrov
status: lean
lean: TopologyByExample.TorontoOrder.alexandrov
---
## Statement

Every [T₀](../properties/t0.md) [Toronto space](../properties/toronto.md)
failing [T₁](../properties/t1.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

On a finite space an intersection of open sets has only finitely many
distinct factors. In the infinite case, the
[order classification](toronto-order-classification.md) gives either
all upper sets or all lower sets as the open sets. Each family is
closed under arbitrary intersections. $\blacksquare$

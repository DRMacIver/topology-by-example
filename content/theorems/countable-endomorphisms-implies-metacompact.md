---
name: A space with countably many continuous self-maps is metacompact
kind: implication
hypotheses: [countable-endomorphisms]
conclusion: metacompact
status: lean
lean: TopologyByExample.CountableEndomorphisms.metacompact
---
## Statement

Every space with [countably many continuous self-maps](../properties/countable-endomorphisms.md)
is [metacompact](../properties/metacompact.md).

## Proof

The space is [countable](countable-endomorphisms-implies-countable.md).
If it is $T_1$ then [countability suffices](countable-t1-implies-metacompact.md).
Otherwise it is [Noetherian](countable-endomorphisms-not-t1-implies-noetherian.md),
hence [compact](noetherian-implies-compact.md), so every open cover has
a finite subcover. $\blacksquare$

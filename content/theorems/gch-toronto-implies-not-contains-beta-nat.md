---
name: Under GCH, Toronto spaces contain no copy of βℕ
kind: implication
hypotheses: [toronto]
conclusion: ~contains-beta-nat
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoBeta.no_beta
---
## Statement

Assume [GCH](../axioms/gch.md). No [Toronto space](../properties/toronto.md)
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Any such space would be infinite and would therefore
[contain a closed copy](toronto-closed-beta-nat.md).
This [contradicts GCH](gch-toronto-no-closed-beta-nat.md). $\blacksquare$

---
name: Countable-dimensional spaces of countable spread under PFA
kind: implication
hypotheses: [countable-dimensional, countable-spread]
conclusion: hereditarily-lindelof
axioms: [pfa]
status: lean
lean: TopologyByExample.NoS.pfa_dimensional
lean_proof: "TopologyByExample.NoS.pfa_dimensional (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[countable-dimensional](../properties/countable-dimensional.md)
space of [countable spread](../properties/countable-spread.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Cover the space by countably many [zero-dimensional](../properties/zero-dimensional.md)
subspaces. Each is regular since it has a clopen base. Each inherits
countable spread, so the [regular case](pfa-regular-spread-hereditarily-lindelof.md)
makes it hereditarily Lindelöf. Every subspace is then a countable union
of Lindelöf subspaces. Take a countable subcover on each piece and combine
them. $\blacksquare$

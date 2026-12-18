---
name: Hereditarily paracompact spaces with the countable chain condition are hereditarily Lindelöf
kind: implication
hypotheses: [countable-chain-condition, hereditarily-paracompact]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.hereditarilyLindelof_of_ccc_hp
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md)
space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

An open subspace inherits the countable chain condition because each of
its open sets is open in the ambient space. The subspace is paracompact
by hypothesis and therefore
[Lindelöf](paracompact-countable-chain-condition-implies-lindelof.md).

Now let $A$ be any subspace. Write an open cover of $A$ as traces of
ambient open sets. Their union is open and hence Lindelöf by the first
step. A countable subfamily covering the union gives a countable
subcover of $A$ on taking traces. $\blacksquare$

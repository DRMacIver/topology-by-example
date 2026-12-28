---
property: small-diagonal
when: [thin]
value: true
status: lean
lean: TopologyByExample.LadderSystems.Data.smallDiagonal
lean_proof: 'TopologyByExample.LadderSystems.Data.smallDiagonal A h_thin'
references:
- source: gruenhage-small-diagonal
  locator: Lemma 5.1, pp. 13–14
---
Any set of nodes meeting each ladder only finitely often is
closed, since each tip has a tail missing the set. The nodes
are isolated, so such a set is also discrete.

Every uncountable subset of the space contains uncountably many
nodes or uncountably many tips. In the first case take an
uncountable subset of the nodes meeting each ladder finitely
often. In the second take the tips in the subset, which form a
[closed](../results/closed-tips.md) [discrete](../results/discrete-tips.md)
set. Apply the
[closed discrete subset criterion](../../../theorems/small-diagonal-closed-discrete-subsets.md)
in this [$T_1$ space](t1.md). $\blacksquare$

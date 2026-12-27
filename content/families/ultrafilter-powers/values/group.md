---
property: admits-topological-group-structure
value: true
status: lean
lean: TopologyByExample.Canjar.topological_group
lean_proof: 'TopologyByExample.Canjar.topological_group p.val J'
---
In each position take the product of two bits to be one if they
agree and zero otherwise. This is the group of order two with
identity one. In each row the new set of ones contains the
intersection of the two previous sets of ones, so it belongs to
$p$. The all-one array is the identity and each array is its own
inverse. The operation is continuous since each output bit uses
just the two input bits in its position. $\blacksquare$

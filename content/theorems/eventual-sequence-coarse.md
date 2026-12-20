---
name: Pointwise observation of eventually constant sequences
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, first-countable]
status: lean
lean: TopologyByExample.FrechetJoin.coarse_properties
---
## Statement

For an abelian group $L$ let $E(L)$ consist of pairs $(\ell,s)$
where $s$ is a sequence in $L$ eventually equal to $\ell$, with
coordinatewise addition. Give it the topology induced by
$(\ell,s)\mapsto s$ into $L_d^{\mathbb N}$, with $L_d$ discrete.
This is a first-countable Hausdorff group topology.

## Proof

The projection is an injective homomorphism because $s$ determines
its eventual value. The target is a Hausdorff topological group.
Prescribing an initial segment of each length gives a countable
neighbourhood base at every sequence. Restrict to the subgroup. $\blacksquare$

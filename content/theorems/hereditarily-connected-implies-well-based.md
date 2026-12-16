---
name: Hereditarily connected spaces are well-based
kind: implication
hypotheses: [hereditarily-connected]
conclusion: well-based
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.wellBased
cross_ids:
  pi-base: [T000549]
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
space is [well-based](../properties/well-based.md).

## Proof

Fix $x$ and enumerate its open neighbourhoods in an arbitrary well-order.
Keep a neighbourhood if it is contained in every earlier one. Since open
sets form a chain under inclusion, the first neighbourhood contained in a
given neighbourhood $U$ is kept. Indeed, every earlier one fails to lie
in $U$ and therefore contains $U$. The retained neighbourhoods thus form
a base well-ordered by reverse inclusion. $\blacksquare$

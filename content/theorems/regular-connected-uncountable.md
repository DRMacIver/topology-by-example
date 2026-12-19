---
name: A connected regular space with closed points is uncountable if nontrivial
kind: general
concerns:
  properties: [regular, t1, connected, countable, subsingleton]
status: lean
lean: TopologyByExample.HomogeneousCut.uncountable
---
## Statement

A [connected](../properties/connected.md)
[regular](../properties/regular.md) [$T_1$](../properties/t1.md) space
with two distinct points is uncountable.

## Proof

If the space were countable it would be Lindelöf, hence normal by
regularity. Urysohn’s lemma would give a continuous real function
sending the two points to $0$ and $1$. Its image would contain the
whole interval $[0,1]$ by connectedness. $\blacksquare$

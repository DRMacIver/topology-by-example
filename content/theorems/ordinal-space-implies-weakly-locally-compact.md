---
name: 'Ordinal spaces are weakly locally compact'
kind: implication
hypotheses: [ordinal-space]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.OrdinalTopologySpace.weak
cross_ids:
  pi-base: [T000490]
---
## Statement

Every [ordinal space](../properties/ordinal-space.md) is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

In the well order, each initial segment $[0,x]$ is open. It ends just
before the successor of $x$, or is the whole space. It is also compact
by induction on $x$. Indeed, a member of an open cover containing $x$
covers a final interval $(y,x]$ if $x>0$, leaving $[0,y]$ to be covered
by finitely many members by induction. For $x=0$ one member suffices. $\blacksquare$

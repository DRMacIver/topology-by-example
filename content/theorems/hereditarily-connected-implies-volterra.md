---
name: 'A hereditarily connected space is Volterra'
kind: implication
hypotheses: [hereditarily-connected]
conclusion: volterra
status: lean
lean: TopologyByExample.VolterraSpace.of_hereditarilyConnected
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[Volterra](../properties/volterra.md).

## Proof

Given dense $G_\delta$ sets $A,B$ and a nonempty open set $U$, choose $x\in U\cap A$
and $y\in U\cap B$. By hereditary connectedness one of the two points lies in the
closure of the other. If $y\in\overline{\{x\}}$, each open set containing $y$
contains $x$. Thus $x\in B$ since $B$ is an intersection of open sets. In the
other case $y\in A$. Either point so obtained belongs to $U\cap A\cap B$. $\blacksquare$

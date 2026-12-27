---
name: 'Bounded turning implies local connectedness'
kind: general
concerns: {properties: [locally-connected, connected]}
status: lean
lean: TopologyByExample.IsBoundedTurning.locallyConnectedSpace
---
## Statement

A subset $S$ of a metric space has *bounded turning* if some $C\ge 1$ works
for every pair $x,y\in S$ in the following sense. There is a connected
subset of $S$ containing $x,y$ of diameter at most $C\,d(x,y)$.
Such a set is [locally connected](../properties/locally-connected.md).

## Proof

In the subspace metric, the component of $x$ in $B(x,r)$ contains $B(x,r/C)$.
Indeed a connected set joining $x$ to any point in the smaller ball can
be chosen to have diameter less than $r$. Thus the components of open
sets are open. $\blacksquare$

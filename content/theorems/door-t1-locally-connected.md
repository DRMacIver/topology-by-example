---
name: 'Local connectedness in T₁ door spaces'
kind: implication
hypotheses: [door, t1, ~discrete, ~almost-discrete, ~totally-disconnected]
conclusion: locally-connected
status: lean
lean: TopologyByExample.DoorSpace.locallyConnected
---
## Statement

A [$T_1$](../properties/t1.md) [door space](../properties/door.md) with at least two nonisolated points is locally
connected if it is not [totally disconnected](../properties/totally-disconnected.md).

## Proof

Let $N$ be the set of nonisolated points and $\mathcal U$ the ultrafilter
in the [description of the topology](door-ultrafilter-presentation.md).
Choose a connected set $C$ with at least two points. Since isolated
singletons are clopen, $C\subseteq N$. If $C\notin\mathcal U$, then
for every $x\in C$ the set $(X\setminus C)\cup\{x\}$ is open, so $C$
is discrete. This contradicts connectedness. Hence $C$ and $N$ both
belong to $\mathcal U$.

Every open set meeting $N$ belongs to $\mathcal U$.
Given $x\in N$ and an open neighbourhood $V$ of $x$, the set $V\cap N$
is therefore an open neighbourhood in $\mathcal U$. Any two open
sets meeting $V\cap N$ have intersection meeting it, by the filter
property. Thus $V\cap N$ is connected. At isolated points the singleton
itself is a connected open neighbourhood. $\blacksquare$

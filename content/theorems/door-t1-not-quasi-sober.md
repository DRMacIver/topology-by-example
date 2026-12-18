---
name: 'An obstruction to quasi-sobriety in T₁ door spaces'
kind: implication
hypotheses: [door, t1, ~discrete, ~almost-discrete, ~totally-disconnected]
conclusion: ~quasi-sober
status: lean
lean: TopologyByExample.DoorSpace.not_quasiSober
---
## Statement

A [$T_1$](../properties/t1.md) [door space](../properties/door.md) with at least two nonisolated points that is not
[totally disconnected](../properties/totally-disconnected.md) fails to be [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $N$ be the set of nonisolated points and $\mathcal U$ the ultrafilter
in the [description of the topology](door-ultrafilter-presentation.md).
Choose a connected set $C$ with at least two points. Since isolated
singletons are clopen, $C\subseteq N$. If $C\notin\mathcal U$, then
for every $x\in C$ the set $(X\setminus C)\cup\{x\}$ is open, so $C$
is discrete. This contradicts connectedness. Hence $C$ and $N$ both
belong to $\mathcal U$.

Every open set meeting $N$ belongs to $\mathcal U$.
Consequently two open sets meeting $N$ have intersection meeting $N$,
so $N$ is irreducible. Its complement is open as a union of isolated
singletons. This closed irreducible set contains at least two points,
whereas the closure of each point is a singleton. $\blacksquare$

---
name: 'Extremal disconnectedness of door spaces with two nonisolated points'
kind: implication
hypotheses: [door, ~discrete, ~almost-discrete]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.DoorSpace.extremallyDisconnected
---
## Statement

Every [door space](../properties/door.md) with at least two nonisolated points is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

By the [ultrafilter description](door-ultrafilter-presentation.md),
each member of an ultrafilter $\mathcal U$ is open. The closure of
a member of $\mathcal U$ still belongs to $\mathcal U$, so it is
open. An open set outside $\mathcal U$ has complement in $\mathcal U$,
so it is already closed. $\blacksquare$

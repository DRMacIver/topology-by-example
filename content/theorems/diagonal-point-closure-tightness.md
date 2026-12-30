---
name: Countable paracompactness from countable tightness and diagonal neighbourhoods
kind: implication
hypotheses: [strongly-collectionwise-normal, lindelof, connected, countable-tightness, ~ultraconnected]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.DiagonalPointClosures.countablyParacompact_of_tight
---
## Statement

Every [connected](../properties/connected.md)
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
[Lindelöf](../properties/lindelof.md) space of
[countable tightness](../properties/countable-tightness.md) that is
[not ultraconnected](../properties/ultraconnected.md) is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Suppose otherwise and choose the [point closure $D$ and closed set $C$](diagonal-point-closure-obstruction.md).
Since $C$ is nonempty and proper, connectedness gives a point of $C$ in
the closure of its complement. By countable tightness the point lies in
the closure of a countable subset $A$ of the complement. The singleton
closures of the points of $A$ all miss $D$, so the chosen point has
a neighbourhood missing all of them, a contradiction. $\blacksquare$

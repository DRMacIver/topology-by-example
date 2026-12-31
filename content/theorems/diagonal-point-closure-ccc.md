---
name: Countable paracompactness from the countable chain condition and diagonal neighbourhoods
kind: implication
hypotheses: [strongly-collectionwise-normal, lindelof, connected, ~ultraconnected, countable-chain-condition]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.DiagonalPointClosures.countablyParacompact_of_ccc
---
## Statement

Every [connected](../properties/connected.md)
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
[Lindelöf](../properties/lindelof.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
that is [not ultraconnected](../properties/ultraconnected.md) is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Suppose otherwise and choose the [point closure $D$ and closed set $C$](diagonal-point-closure-obstruction.md).
By Zorn's lemma take a maximal disjoint family of nonempty open sets
whose closures miss $D$. It is countable, so each point of $C$ has an
open neighbourhood $U$ missing all these closures.

If $U$ contained a point outside $C$, its closure as a singleton would
miss $D$. The space is
[collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md)
and hence [normal](collectionwise-normal-implies-normal.md).
It follows that this point has an open neighbourhood with closure
disjoint from $D$. Intersecting the neighbourhood with $U$ would give
a further member for the disjoint family. Thus $U\subseteq C$, making
$C$ open as well as closed. This contradicts connectedness since $C$
is nonempty and proper. $\blacksquare$

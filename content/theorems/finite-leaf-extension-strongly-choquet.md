---
name: Strong Choquet property of a private sequence extension
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: strongly-choquet
status: lean
lean: TopologyByExample.FiniteLeafExtension.stronglyChoquetSpace_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ is [strongly Choquet](../properties/strongly-choquet.md) if and only if $X$ is.

## Proof

The space $X$ is a retract of $L(X)$ under the projection $\pi$, and a retract of a strongly Choquet space is strongly
Choquet. Indeed, for a retraction $r:Z\to R$ the second player answers a point $x\in R$ with neighbourhood $U$ by the
trace on $R$ of the reply that a winning strategy on $Z$ gives for $x$ and $r^{-1}(U)\cap W$, where $W$ is its previous
reply. If $z$ lies in all the sets played on $Z$, then $r(z)$ lies in all the sets $U$.

Conversely, fix a winning strategy on $X$ for the player who answers. On $L(X)$, answer an added point by its singleton,
so that the point stays in all later sets. Answer a point $x\in X$ with open neighbourhood $U$ by $\pi^{-1}(W)\cap U$,
where $W$ is the neighbourhood given by the strategy on $X$ for the projections of the points and the traces of the
open sets played so far. If no added point is ever played, the traces form a play on $X$ that follows the winning
strategy. So some point of $X$ belongs to all the open sets. $\blacksquare$

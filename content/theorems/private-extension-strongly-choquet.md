---
name: Strong Choquet property of a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: strongly-choquet
status: lean
lean: TopologyByExample.PrivateExtension.stronglyChoquetSpace_iff
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ is [strongly Choquet](../properties/strongly-choquet.md) if and only if $X$ is.

## Proof

The space $X$ is a retract of $P(X)$ under the projection $\pi$, and a retract of a strongly Choquet space is strongly
Choquet.

Conversely, fix a winning strategy on $X$ for the player who answers. On $P(X)$ this player uses two rules. If the point
played is a leaf, the answer is its singleton, and that leaf stays in all later sets. If the point played is
$x\in X$ with open neighbourhood $U$, the player consults the strategy on $X$, applied to the projections of the points
played so far and the traces of the open sets played so far. If the strategy gives the neighbourhood $W$ of $x$, the
answer is $\pi^{-1}(W)\cap U$. When no leaf is ever played, the traces form a play on $X$ that follows the winning
strategy. So some point of $X$ belongs to every trace, and hence to every open set played on $P(X)$. $\blacksquare$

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

Let $\pi$ be the projection. Fix a winning strategy on $P(X)$ for the player who answers. When $x$ is played in an open set
$U$ of $X$, this player considers the move that plays $x$ in $\pi^{-1}(U)\cap W$ on $P(X)$, where $W$ is the last reply of the
strategy (and $W=P(X)$ in the first round). If the strategy replies with $W'$, the answer on $X$ is $W'\cap X$. It is contained in
$U$, because $\pi$ fixes the points of $X$. The next point played lies in $W'$, so the next move on $P(X)$ is legal. Some
point $y$ lies in all the sets played on $P(X)$, and then $\pi(y)$ lies in all the sets played on $X$.

Conversely, fix a winning strategy on $X$ for the player who answers. On $P(X)$ this player uses two rules. If the point
played is a leaf, the answer is its singleton, and that leaf stays in all later sets. If the point played is
$x\in X$ with open neighbourhood $U$, the player consults the strategy on $X$, applied to the projections of the points
played so far and the traces of the open sets played so far. If the strategy gives the neighbourhood $W$ of $x$, the
answer is $\pi^{-1}(W)\cap U$. When no leaf is ever played, the traces form a play on $X$ that follows the winning
strategy. So some point of $X$ belongs to every trace, and hence to every open set played on $P(X)$. $\blacksquare$

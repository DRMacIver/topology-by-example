---
value: false
status: lean
lean: TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
---
Suppose that $K$ is locally connected. The set $K^* = K \setminus \{p\}$ is open in $K$, since
points are closed in the metrizable space $K$. An open subspace of a locally connected space is
locally connected: a neighbourhood in $K^*$ of a point of $K^*$ is a neighbourhood of it in $K$, so
it contains a connected open neighbourhood, which lies in $K^*$ and is open there. The space $K^*$
is [totally disconnected](../punctured-knaster-kuratowski-fan/totally-disconnected.md), so it is
discrete, since
[locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md).
But no point of $K^*$ is isolated in it: a point $\ell(c, y)$ of $K^*$ is the limit of the points
$\ell(c, y_n)$ for a sequence $y_n \downarrow y$ in $(y, \tfrac12)$ of rationals if $c \in E$ and of
irrationals if $c \in F$, and these points lie in $K^*$ and differ from $\ell(c, y)$. This
contradiction shows that $K$ is not locally connected. $\blacksquare$

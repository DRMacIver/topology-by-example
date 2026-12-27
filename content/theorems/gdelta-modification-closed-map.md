---
name: When a closed map remains closed after $G_\delta$ modification
kind: general
concerns: {operators: [gdelta-modification], properties: [compact, lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.GDeltaModification.closedMap
---
## Statement

Suppose $f:X\to Y$ is closed and each fibre is
[compact](../properties/compact.md) with a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).
Then $f:X_\delta\to Y_\delta$ is closed.

## Proof

Let $F$ be closed in $X_\delta$ and $y\notin f[F]$.
The [basic neighbourhood theorem](gdelta-modification-compact-neighbourhood.md)
gives open sets $U_n$ of $X$ with
$f^{-1}(\{y\})\subseteq\bigcap_n U_n\subseteq X\setminus F$.
Then $\bigcap_n(Y\setminus f[X\setminus U_n])$ is an open
neighbourhood of $y$ in $Y_\delta$ missing $f[F]$. $\blacksquare$

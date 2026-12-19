---
name: Points in hereditarily Lindelöf totally disconnected spaces are $G_\delta$
kind: implication
hypotheses: [hereditarily-lindelof, totally-disconnected]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.DispersionCardinality.gdelta
lean_proof: "@TopologyByExample.DispersionCardinality.gdelta X t h1 h2"
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[totally disconnected](../properties/totally-disconnected.md) space
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix $x\in X$ and let $F$ be the intersection of all closed $G_\delta$
sets containing $x$. Their open complements cover $X\setminus F$.
By hereditary Lindelöfness a countable subfamily suffices, so $F$
is itself a closed $G_\delta$.

The set $F$ is connected. Otherwise it would have a proper relatively
clopen subset $C$ containing $x$. Since $F$ is closed, $C$ is closed
in $X$. Also $C=F\cap U$ for some open $U\subseteq X$, so $C$ is a
$G_\delta$ in $X$. This contradicts the minimality of $F$.

Total disconnectedness now gives $F=\{x\}$. $\blacksquare$

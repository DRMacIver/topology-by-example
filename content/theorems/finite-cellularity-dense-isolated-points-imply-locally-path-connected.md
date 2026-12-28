---
name: Local path connectedness from dense isolated points and finite cellularity
kind: implication
hypotheses: [countably-many-regular-open-sets, dense-isolated-points]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.locallyPathConnected
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
and [dense isolated points](../properties/dense-isolated-points.md)
is [locally path connected](../properties/locally-path-connected.md).

## Proof

The isolated singletons form a [finite family](finite-regular-open-algebra.md),
so their closures cover $X$ by density. Let $x$ lie in an open set $U$.
Remove from $U$ the closures of all isolated singletons whose closures
miss $x$. This leaves an open neighbourhood $V$ of $x$.

For any $y\in V$ choose an isolated $d$ with $y\in\overline{\{d\}}$.
Then $x\in\overline{\{d\}}$ too, and $d\in U$. The path taking the
value $x$ at $0$, $y$ at $1$ and $d$ on $(0,1)$ is continuous
because every neighbourhood of either endpoint contains $d$.
Thus the path component of $x$ in $U$ contains $V$. Applying the
same argument at every point of the component shows it is open. $\blacksquare$

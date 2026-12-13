---
name: Compactness of the Smyth powerdomain
kind: transfer
operator: smyth-powerdomain
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.SmythPowerdomain.compactSpace_iff
---
## Statement

The [Smyth powerdomain](../operators/smyth-powerdomain.md)
$\mathcal P_S(X)$ is [compact](../properties/compact.md) if and only if
$X$ is compact.

## Proof

If $X$ is nonempty and compact, it is itself a point of $\mathcal P_S(X)$.
The only open box containing this point is the whole powerdomain, so any
open cover contains the whole space as a member. For empty $X$ the
powerdomain is empty and compact.

Conversely, take an open cover of $X$. For every finite subfamily take
the open box determined by its union. These boxes cover $\mathcal P_S(X)$,
since each member of the powerdomain is compact. If the powerdomain is
compact, finitely many boxes suffice. The corresponding finite subfamilies
together cover $X$, since each $x\in X$ belongs to the saturation of
$\{x\}$, a compact saturated set. Indeed, any open set containing $x$
contains that saturation. $\blacksquare$

---
name: Stationary common fixed points of continuous ordinal injections
kind: general
concerns: {properties: [countable-extent, homeomorphism-fixed-point-property, locally-countable]}
status: lean
lean: TopologyByExample.ChartOrdinal.common_fixed
---
## Statement

Give $\omega_1$ a topology finer than or equal to the order
topology and assume [countable extent](../properties/countable-extent.md).
Every countable family of continuous self-injections has a
[stationary](../glossary/club-and-stationary-sets.md)
set of common fixed points.

## Proof

Every initial segment $[0,c]$ is clopen, so the space is locally
countable. By the [cluster point lemma](ordinal-sequence-stationary-clusters.md)
there are stationarily many nonzero cuts $c$ at which some $p$
belongs to the closure of $(b,c)$ for every $b<c$. The clopen
initial segments force $p=c$.

For a continuous injection $f$ choose a left inverse $g$. On a
closed unbounded set of cuts $c$, both $f$ and $g$ carry $[0,c)$
into itself. At any such cut approached by its predecessors,
continuity gives $f(c)\le c$ since $[0,c]$ is closed. If $f(c)<c$
then $c=g(f(c))<c$, a contradiction. Intersecting these closed
unbounded sets for countably many injections preserves stationarity
of the set of cuts under consideration. $\blacksquare$

---
name: Incidences over antipodal sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AntipodalIncidence.nonempty}
lean:
  type: TopologyByExample.AntipodalIncidence.Space
  module: TopologyByExample.Spaces.AntipodalIncidence
forms:
  subject: the incidence space over antipodal sequences
---
## Definition

Let $X$ be the [antipodal quotient of the nonzero real sequences](../antipodal-sequences/index.md).
Take the disjoint union of $X$ and two sets of markers,
$$
P=\operatorname{Homeo}(X)\times\mathcal P(X),
\qquad Q=\mathcal P(X).
$$
Call a triple $x\in X$, $p=(g,V)\in P$, $q\in Q$ incident if
$$
g^{-1}(x)\in V\quad\Longleftrightarrow\quad g^{-1}(x)\in q.
$$
For each incident triple adjoin a distinct point $(x,p,q,t)$
for each real $t$. Call these points edges with endpoints $x,p,q$.

A set is basic open if its trace on $X$ is open and it contains
all but countably many of the edges that have at least one endpoint
in the set. These sets cover the space and are closed under finite
intersections, since the omitted edges for an intersection lie in
the union of the two exceptional sets. In particular each edge is
isolated. The subspace obtained by deleting the edges is the
topological sum of $X$ and the two discrete sets of markers.
Indeed, adjoining all incident edges extends every open set of this
sum to a basic open set.

## Description

The space is [quasi-sober](quasi-sober.md) and
[metacompact](metacompact.md). It has
[finitely many homeomorphism orbits](finitely-many-orbits.md).
The [private extension](../antipodal-incidence-private/index.md)
uses pairs of markers to control the compact-open topology.

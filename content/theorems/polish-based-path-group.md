---
name: The based path group of a Polish group is Polish
kind: general
status: lean
lean: TopologyByExample.PolishGroup.basedPaths_polishSpace
concerns:
  properties: [polish, admits-topological-group-structure, completely-metrizable, separable]
  spaces: [unit-interval]
---
## Statement

Let $G$ be a [Polish](../properties/polish.md) topological group. Give
the space of continuous maps from the [unit interval](../spaces/unit-interval/index.md)
$I$ to $G$ the compact-open topology. Its *based path group*
$$
P(G)=\{\gamma\in C(I,G):\gamma(0)=1\}
$$
with pointwise multiplication and the subspace topology is Polish.

## Proof

A compatible complete metric on $G$ induces the uniform metric on
$C(I,G)$, which gives the compact-open topology since $I$ is compact.
A uniformly Cauchy sequence has a pointwise limit by completeness of
$G$, and convergence is uniform, so the limit is continuous.
The function space is also
[second countable](continuous-map-second-countable-separable.md),
since $I$ and $G$ are second countable and $I$ is locally compact.

Pointwise multiplication and inversion are continuous. Indeed, joint
evaluation $(\gamma,t)\mapsto\gamma(t)$ is continuous by local compactness
of $I$, so evaluating either operation at $t$ gives a jointly continuous
function of the paths and $t$. For a compact $K\subseteq I$ and open
$U\subseteq G$, the condition that all these values for $t\in K$ lie
in $U$ is open in the path variables by compactness of $K$. These are
the inverse images of the subbasic compact-open sets.

The subgroup $P(G)$ is closed by continuity of evaluation at zero.
It inherits a complete metric and a countable base. $\blacksquare$

---
name: Injective paths in an ordinal with indiscrete fibres
kind: general
concerns: {properties: [injectively-path-connected, locally-injectively-path-connected, indiscrete, cardinality-less-than-c]}
status: lean
lean: TopologyByExample.OrdinalFibres.injective_paths
---
## Statement

Let $X$ be an [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
$F_\xi$ for $\xi<\alpha$. If $X$ has at least two points then the following
conditions are equivalent.

1. $X$ is [injectively path connected](../properties/injectively-path-connected.md).
2. $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md).
3. The first fibre $F_0$ has cardinality at least $\mathfrak c$.

## Proof

The space $X$ is connected and Artinian, hence
[Alexandrov](artinian-implies-alexandrov.md) and a
[P-space](alexandrov-implies-p-space.md).
[Injective path connectedness implies its local form](alexandrov-injectively-path-connected-implies-locally-injectively-path-connected.md)
in Alexandrov spaces, and
[the converse holds in connected P-spaces](p-space-connected-locally-injectively-path-connected.md).

The only minimal nonempty open set is $F_0$. As $X$ is connected and has
at least two points, $F_0$ cannot be a clopen singleton. Thus the
[criterion for local injective path connectedness in Artinian spaces](artinian-local-injective-paths.md)
reduces to $|F_0|\geq\mathfrak c$. $\blacksquare$

---
name: Local injective paths over isolated points
kind: general
concerns: {properties: [t0, artinian, locally-injectively-path-connected, has-isolated-point, has-closed-point]}
status: lean
lean: TopologyByExample.IndiscreteFibres.local_paths_iff
---
## Statement

Suppose $p:Y\to X$ exhibits $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$ over a [T₀](../properties/t0.md)
[Artinian](../properties/artinian.md) space $X$.
Then $Y$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
if and only if every isolated point $x$ of $X$ with
$m_x<\mathfrak c$ is closed and satisfies $m_x=1$.

## Proof

The total space is [Artinian](artinian-indiscrete-fibres.md).
Its nonempty open indiscrete subspaces are precisely the fibres over
isolated points. Indeed, every such subspace contains entire fibres,
and it cannot meet two distinct fibres as the base is T₀.

By the [criterion for Artinian spaces](artinian-local-injective-paths.md),
every such fibre of size less than the continuum must be a clopen
singleton, and this condition suffices. Use the
[closed and isolated point tests](indiscrete-fibres-closed-isolated.md)
to express the condition on $X$. $\blacksquare$

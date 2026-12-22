---
name: Closed discrete kernels for spaces with indiscrete fibres
kind: general
concerns: {properties: [artinian, van-douwen-d-space, has-closed-point]}
status: lean
lean: TopologyByExample.IndiscreteFibres.dSpace_iff
---
## Statement

Suppose $p:Y\to X$ exhibits $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over an [Artinian](../properties/artinian.md) space $X$.
Then $Y$ is a [D-space](../properties/van-douwen-d-space.md)
if and only if each point of $X$ has a closed specialisation
whose fibre is a singleton.

## Proof

The total space is [Artinian](artinian-indiscrete-fibres.md),
hence [Alexandrov](artinian-implies-alexandrov.md). Assign each point
its least open neighbourhood. If a closed discrete set of centres
suffices, each centre is a closed point and every point specialises
to one of these centres. The
[description of closed points](indiscrete-fibres-closed-isolated.md)
gives the required condition on $X$.

Conversely suppose this condition holds. Then each point of $Y$
specialises to a closed point, since the projection preserves and
reflects specialisation. The subspace of closed points is T₁ and
Artinian, hence finite. It is therefore closed discrete. Under any
neighbourhood assignment, the neighbourhoods of all its points cover
the space. $\blacksquare$

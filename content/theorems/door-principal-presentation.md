---
name: 'When the ultrafilter of a door space is principal'
kind: general
concerns: {properties: [door, t1, almost-discrete]}
status: lean
lean: TopologyByExample.DoorSpace.principalPresentation
---
## Statement

Let $X$ be a [door space](../properties/door.md) with at least two nonisolated points.
If $X$ fails [$T_1$](../properties/t1.md), there is an isolated point $p$ such that the open sets
are exactly the sets containing $p$ and the sets consisting of isolated points.

## Proof

Choose $p$ with $\{p\}$ nonclosed. Its complement is not open,
so the ultrafilter in the [description of the topology](door-ultrafilter-presentation.md)
cannot contain that complement. Hence it contains $\{p\}$ and consists
precisely of the sets containing $p$. In particular $\{p\}$ is open. $\blacksquare$

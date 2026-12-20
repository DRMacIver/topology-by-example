---
name: Clopen set
aliases: [clopen, closed-and-open set]
topics: [basics, connectedness]
summary: A subset of a topological space that is simultaneously open and closed.
---
## Definition

A subset $C$ of a topological space $X$ is **clopen** if $C$ is both open and closed in $X$. Equivalently, the boundary $\partial C = \overline{C} \setminus \operatorname{int}(C)$ is empty, or the characteristic function $\mathbf{1}_C : X \to \{0, 1\}$ (with $\{0, 1\}$ discrete) is continuous.

The empty set $\emptyset$ and the whole space $X$ are always clopen; the clopen subsets of $X$ form a Boolean algebra under union, intersection, and complementation.

## Role in topology

Clopen sets govern connectedness and disconnectedness:

- A space $X$ is [connected](../properties/connected.md) if and only if $\emptyset$ and $X$ are its only clopen subsets.
- A space has a base of clopen sets precisely when it is [zero-dimensional](../properties/zero-dimensional.md).
- A space is [totally separated](../properties/totally-separated.md) if any two distinct points are separated by a clopen set (that is, every [quasicomponent](component-and-quasicomponent.md) is a singleton).
- A space is [extremally disconnected](../properties/extremally-disconnected.md) if the closure of every open set is clopen.
- Under [Stone duality](stone-duality.md), a [Stone space](../properties/stone-space.md) is completely determined up to homeomorphism by its Boolean algebra of clopen sets.

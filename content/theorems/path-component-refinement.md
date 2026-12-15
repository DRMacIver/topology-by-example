---
name: Refining a path component by opening local path components
kind: general
concerns:
  properties: [path-connected, locally-path-connected]
status: lean
lean: TopologyByExample.LocalOrderCover.continuous_iff
---
## Statement

Fix $x\in X$. Give the path component $P$ of $x$ the topology with
basic neighbourhoods of $y$ the path components of $y$ in open
neighbourhoods of $y$ in $X$. Write $P^*$ for the resulting space.

For every [locally path connected](../properties/locally-path-connected.md)
space $Y$, a function $f:Y\to P^*$ is continuous if and only if its
composite with the inclusion $P^*\to X$ is continuous.

## Proof

The intersection of two open neighbourhoods of $y$ has a path
component at $y$ contained in both of the corresponding components.
Also every point of a component determines that same component.
This gives the claimed basis, and the inclusion into $X$ is continuous.

Conversely suppose the composite into $X$ is continuous, fix $t\in Y$,
and let $U$ be open in $X$ with $f(t)\in U$. The path component of $t$
in $f^{-1}(U)$ is open in $Y$. Its image lies in the path component of
$f(t)$ in $U$, as required. $\blacksquare$

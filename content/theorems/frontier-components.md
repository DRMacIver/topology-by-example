---
name: 'Components of a compact set with connected complement'
kind: general
concerns: {properties: [compact, connected, totally-disconnected]}
status: lean
lean: TopologyByExample.isHomeomorph_connectedComponentsMap_frontier
---
## Statement

Let $K$ be compact with connected nonempty complement in a simply
connected, locally path connected, normal Hausdorff space.
Inclusion of $\partial K$ in $K$ induces a homeomorphism of the
quotient spaces of connected components.

## Proof

For $x\in K$ put $C$ equal to its component. As $C$ is closed and
every point of $\operatorname{int} K$ has a connected neighbourhood
in $K$, we have $\partial C=C\cap\partial K$.

We show that $\partial C$ is connected. First, $C^c$ is connected.
It consists of the connected set $K^c$ together with the other
components of $K$. Each such component has a boundary point since
it is a proper nonempty closed set in a connected space. Thus each
meets $\overline{K^c}$ by the preceding frontier formula.
It follows that $\overline{C^c}$ is connected,
and so is $C$. The unicoherence theorem for normal, locally path
connected, simply connected spaces makes their intersection connected.

Consequently each component of $K$ meets the frontier in precisely
one component of the frontier. Inclusion gives a continuous bijection
of component spaces by the quotient property. The domain is compact
and the target Hausdorff, since components of a compact Hausdorff
space are [intersections of clopen sets](compact-t2-implies-connected-quasicomponents.md). This gives the homeomorphism. $\blacksquare$

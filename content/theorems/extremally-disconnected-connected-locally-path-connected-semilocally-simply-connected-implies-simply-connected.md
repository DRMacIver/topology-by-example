---
name: Simple connectivity in extremally disconnected spaces
kind: implication
hypotheses: [extremally-disconnected, connected, locally-path-connected, semilocally-simply-connected]
conditions: [nonempty]
conclusion: simply-connected
status: lean
lean: TopologyByExample.ExtremallyDisconnectedCovers.simplyConnected_of_connected
---
## Statement

A nonempty [connected](../properties/connected.md),
[locally path connected](../properties/locally-path-connected.md),
[extremally disconnected](../properties/extremally-disconnected.md)
space that is
[semilocally simply connected](../properties/semilocally-simply-connected.md)
is [simply connected](../properties/simply-connected.md).

## Proof

Such a space $X$ is
[path connected](connected-locally-path-connected-implies-path-connected.md).
Fix a basepoint $x$. Form the space $E$ of paths starting at $x$ up
to homotopy with endpoints fixed. A basic neighbourhood of a class
$[\gamma]$ consists of the classes obtained by continuing $\gamma$
along paths in a given open neighbourhood of its endpoint.

The endpoint projection $E\to X$ is a covering. To see this, take an
open path connected neighbourhood $U$ of $y$ in which all loops at $y$
contract in $X$. For each class above $y$, its continuations within $U$
give exactly one class above each point of $U$, since any two choices
of continuation differ by a loop at $y$. Reversing a continuation shows
that these sheets are disjoint and cover the inverse image of $U$.
They are open by construction, and smaller path connected neighbourhoods
inside $U$ show that the projection carries each sheet homeomorphically
onto $U$.

The space $E$ is path connected. The successive initial segments of
$\gamma$ trace a path from the constant class to $[\gamma]$, continuous
because sufficiently short segments stay in any prescribed open
neighbourhood of the current endpoint. The covering projection is
therefore [injective](extremally-disconnected-cover-injectivity.md).
All loops at $x$ represent the same class, as required. $\blacksquare$

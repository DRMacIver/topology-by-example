---
name: Compact GO-spaces with open orbits are totally disconnected
kind: implication
hypotheses: [compact, go-space, open-orbits]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.OpenOrbitsSpace.totallyDisconnected_of_compact_go
---
## Statement

A [compact](../properties/compact.md) [GO-space](../properties/go-space.md)
with [open orbits](../properties/open-orbits.md) is
[totally disconnected](../properties/totally-disconnected.md).

## Proof

Each orbit is clopen, since its complement is a union of other open
orbits. Thus each connected component $C$ [lies in a single orbit](preconnected-subset-clopen.md).
Any homeomorphism taking one point of $C$ to another carries $C$
onto itself, so $C$ is homogeneous. It is also compact, being closed
in a compact space.

Choose a [linear order inducing the topology](compact-go-space-implies-linearly-orderable.md).
If $a<b$ in $C$, the open rays below $b$ and above $a$ cover $C$
and each meets $C$. By connectedness their intersection contains
some $c\in C$. Now the two open rays at $c$ separate
$C\setminus\{c\}$, contradicting the fact that
[compact homogeneous spaces have no cut points](compact-homogeneous-implies-no-cut-point.md).
Thus each component is a singleton. $\blacksquare$

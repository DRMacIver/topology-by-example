---
name: Splitting off a contractible component of a rigid H-space
kind: general
concerns: {properties: [finite, rigid, t0, h-space, connected, contractible]}
status: lean
lean: TopologyByExample.ArtinianSpace.split_rigid_unit
---
## Statement

A disconnected finite [rigid](../properties/rigid.md) T₀
[H-space](../properties/h-space.md) is homeomorphic to a sum
$S\sqcup P$ of finite T₀ spaces with $S$ nonempty and rigid
and $P$ contractible.

## Proof

Choose a contractible path component $P$ by the
[Artinian H-space criterion](artinian-h-space-contractible-component.md).
Path components are clopen in Alexandrov spaces. The complement $S$
is nonempty by disconnectedness. Every homeomorphism of $S$ extends
by the identity on $P$, so rigidity passes to $S$. $\blacksquare$

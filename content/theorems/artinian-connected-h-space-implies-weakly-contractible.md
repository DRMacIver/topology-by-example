---
name: Connected Artinian H-spaces are weakly contractible
kind: implication
hypotheses: [artinian, connected, h-space]
conclusion: weakly-contractible
status: lean
lean: TopologyByExample.ArtinianSpace.weak_of_unit
---
## Statement

Every [connected](../properties/connected.md)
[Artinian](../properties/artinian.md) [H-space](../properties/h-space.md)
is [weakly contractible](../properties/weakly-contractible.md).

## Proof

An Artinian space $X$ is [Alexandrov](artinian-implies-alexandrov.md)
and hence [locally path connected](alexandrov-implies-locally-path-connected.md).
Connectedness therefore gives
[path connectedness](connected-locally-path-connected-implies-path-connected.md).

Take a [finite open cover by nonempty ultraconnected sets](artinian-ultraconnected-cover.md).
The identity of $X$ is homotopic to a map
[factoring through one member](h-space-ultraconnected-cover-domination.md).
That member is itself Alexandrov and thus
[weakly contractible](alexandrov-ultraconnected-nonempty-implies-weakly-contractible.md).
Every map from a sphere into $X$ is therefore homotopic to a map
through this member, and so is nullhomotopic. The homotopy unit gives
a point of $X$. $\blacksquare$

---
name: Homeomorphisms of private extensions of Alexandrov spaces
kind: transfer
operator: private-extension
clauses:
  - [~arg1.alexandrov, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.PrivateExtension.compactOpen_of_alexandrov
lean_proof: fun h ↦ @TopologyByExample.PrivateExtension.compactOpen_of_alexandrov X _ h
---
## Statement

The [private extension](../operators/private-extension.md) of an
[Alexandrov space](../properties/alexandrov.md) has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Write $P$ for the extension. For each $x\in P$ choose an isolated point
$a$ such that every open set containing $k(x)$ also contains $x$
whenever the homeomorphism $k$ fixes $a$. For a leaf take $a=x$.
For an original point take either of its leaves. Indeed, $k(x)$ is
again an original point since the leaves are exactly the isolated points.
Every open neighbourhood of $k(x)$ contains $k(a)=a$. Applying this
to the expansions of open neighbourhoods in the original space shows
that those neighbourhoods contain $x$, as required.

Fix a homeomorphism $f$. The condition $g(f^{-1}(a))=a$ defines a
compact-open neighbourhood of $f$. Apply the preceding observation
to $k=g\circ f^{-1}$ at $x$. Every open set containing $f^{-1}(x)$
has open image under $g$ containing $k(x)$, so that image contains $x$.
Since $P$ is [Alexandrov](private-extension-alexandrov.md), the image
contains the least open neighbourhood of $x$. Thus inverse evaluation
$(g,y)\mapsto g^{-1}(y)$ is continuous at $(f,x)$. This gives continuity
of inversion in the compact-open topology, and composition is continuous
by [local compactness](alexandrov-implies-locally-compact.md).
$\blacksquare$

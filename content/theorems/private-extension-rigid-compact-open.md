---
name: Homeomorphisms of a private extension over a rigid locally compact space
kind: transfer
operator: private-extension
clauses:
  - [~arg1.rigid, ~arg1.locally-compact, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.PrivateExtension.compactOpen_of_rigid
lean_proof: fun h k ↦ @TopologyByExample.PrivateExtension.compactOpen_of_rigid X _ h k
---
## Statement

If $X$ is [rigid](../properties/rigid.md) and
[locally compact](../properties/locally-compact.md), the
[private extension](../operators/private-extension.md) $P(X)$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

The original points are precisely the nonisolated points. Every
homeomorphism $h$ therefore restricts to a homeomorphism of $X$,
which must be the identity. Write $\pi$ for the projection to $X$.
Each point $z$ specialises to $\pi(z)$ in the extension. Applying $h$
and projecting shows that $\pi(h(z))$ specialises to $\pi(z)$ in $X$.
Applying the same argument to $h^{-1}$ gives the converse. Rigidity
implies $T_0$ since transposing two indistinguishable points would
give a nonidentity homeomorphism. Hence $\pi(h(z))=\pi(z)$.

Thus $h$ only permutes the two leaves over each original point.
In particular, inversion is the identity map. Composition is continuous
in the compact-open topology by
[local compactness of the extension](private-extension-locally-compact.md).
$\blacksquare$

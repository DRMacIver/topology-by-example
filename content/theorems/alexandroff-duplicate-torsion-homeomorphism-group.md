---
name: The torsion property of the homeomorphism group descends from the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.torsion-homeomorphism-group, arg1.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.torsion
lean_proof: "(TopologyByExample.HomeoGroups.duplicateExtension X).torsion"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), then so does $X$.

## Proof

Each homeomorphism $h$ of $X$ acts by $i(x)\mapsto i(h(x))$ and
$o(x)\mapsto o(h(x))$. This permutes the generating open sets, since
it carries each outer singleton to an outer singleton and $p^{-1}(U)$
to $p^{-1}(h[U])$.

If a positive power of the extension is the identity, its restriction
to the invariant copy of $X$ shows that the same power of the original
homeomorphism is the identity. $\blacksquare$

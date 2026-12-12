---
name: Commutativity of the homeomorphism group descends from the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.abelian-homeomorphism-group, arg1.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.abelian
lean_proof: "(TopologyByExample.HomeoGroups.duplicateExtension X).abelian"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md), then so does $X$.

## Proof

Each homeomorphism $h$ of $X$ acts by $i(x)\mapsto i(h(x))$ and
$o(x)\mapsto o(h(x))$. This permutes the generating open sets, since
it carries each outer singleton to an outer singleton and $p^{-1}(U)$
to $p^{-1}(h[U])$.

If the extensions of two homeomorphisms commute, restricting their
compositions to the invariant copy of $X$ shows that the original
homeomorphisms commute. $\blacksquare$

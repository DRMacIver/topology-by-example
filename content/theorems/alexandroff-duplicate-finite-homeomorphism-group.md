---
name: Finiteness of the homeomorphism group descends from the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.finite-homeomorphism-group, arg1.finite-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.finiteGroup
lean_proof: "(TopologyByExample.HomeoGroups.duplicateExtension X).finiteGroup"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
has a [finite homeomorphism group](../properties/finite-homeomorphism-group.md), then so does $X$.

## Proof

Each homeomorphism $h$ of $X$ acts by $i(x)\mapsto i(h(x))$ and
$o(x)\mapsto o(h(x))$. This permutes the generating open sets, since
it carries each outer singleton to an outer singleton and $p^{-1}(U)$
to $p^{-1}(h[U])$.

Distinct maps have distinct extensions, so only finitely many maps
are possible if the larger space has finite homeomorphism group. $\blacksquare$

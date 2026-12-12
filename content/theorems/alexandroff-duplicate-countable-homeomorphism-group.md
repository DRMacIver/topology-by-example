---
name: Countability of the homeomorphism group descends from the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.countable-homeomorphism-group, arg1.countable-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.countableGroup
lean_proof: "(TopologyByExample.HomeoGroups.duplicateExtension X).countableGroup"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md), then so does $X$.

## Proof

Each homeomorphism $h$ of $X$ acts by $i(x)\mapsto i(h(x))$ and
$o(x)\mapsto o(h(x))$. This permutes the generating open sets, since
it carries each outer singleton to an outer singleton and $p^{-1}(U)$
to $p^{-1}(h[U])$.

Distinct maps have distinct extensions. Thus the homeomorphism group
of $X$ injects into a countable set. $\blacksquare$

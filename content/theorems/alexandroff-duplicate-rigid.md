---
name: Rigidity descends from the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.rigid, arg1.rigid]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.rigid
lean_proof: "(TopologyByExample.HomeoGroups.duplicateExtension X).rigid"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
is [rigid](../properties/rigid.md), then so is $X$.

## Proof

Each homeomorphism $h$ of $X$ acts by $i(x)\mapsto i(h(x))$ and
$o(x)\mapsto o(h(x))$. This permutes the generating open sets, since
it carries each outer singleton to an outer singleton and $p^{-1}(U)$
to $p^{-1}(h[U])$.

If every such extension is the identity, its restriction to the copy
of $X$ is also the identity. $\blacksquare$

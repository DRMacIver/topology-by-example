---
name: Fixed points of homeomorphisms of an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.homeomorphism-fixed-point-property, arg1.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.reflectHFPP
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md),
then so does $X$.

## Proof

Each homeomorphism $h$ of $X$ acts by $i(x)\mapsto i(h(x))$ and
$o(x)\mapsto o(h(x))$. This permutes the generating open sets, since
it carries each outer singleton to an outer singleton and $p^{-1}(U)$
to $p^{-1}(h[U])$.

A fixed point of the lifted homeomorphism projects to a fixed point
of $h$. $\blacksquare$

---
name: Quasi-regular
role: secondary
counted: false
lean: (TopologyByExample.QuasiRegularSpace X)
lean_invariant: TopologyByExample.QuasiRegularSpace.invariant
forms:
  adjective: quasi-regular
  predicate: is quasi-regular
  negation: is not quasi-regular
  plural: are quasi-regular
  plural_negation: are not quasi-regular
---
## Definition

A space $X$ is **quasi-regular** if every nonempty open set $U$ contains the closure of some
nonempty open set $V$.

## Motivation

[Regularity](../theorems/regular-implies-quasi-regular.md) allows the choice of $V$
to keep any prescribed point of $U$. In the [Baire category argument](../theorems/feebly-compact-quasi-regular-implies-baire.md)
for feebly compact spaces it suffices to keep $V$ nonempty.
Quasi-regularity passes to [dense subspaces](../theorems/quasi-regular-dense-subspaces.md)
and to [arbitrary products](../theorems/quasi-regular-products.md).

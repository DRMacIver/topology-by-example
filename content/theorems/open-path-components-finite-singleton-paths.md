---
name: Restrictions on the homeomorphism group force finitely many singleton path components when path components are open
kind: general
concerns:
  properties: [open-path-components, has-isolated-point, countable-homeomorphism-group, torsion-homeomorphism-group, abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.DispersionIsolated.finite_singleton_paths
---
## Statement

Suppose $X$ has [open path components](../properties/open-path-components.md).
If its homeomorphism group is
[countable](../properties/countable-homeomorphism-group.md),
[torsion](../properties/torsion-homeomorphism-group.md) or
[abelian](../properties/abelian-homeomorphism-group.md), then $X$ has
only finitely many singleton path components.

## Proof

Each path component is clopen, since its complement is a union of the
other open path components. The [connected components are open](open-path-components-implies-open-components.md),
so there are [only finitely many clopen singletons](open-components-finite-clopen-singletons.md).
$\blacksquare$

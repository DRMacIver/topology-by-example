---
name: Fixed points from a compact normal invariant component
kind: implication
hypotheses: [artinian, t0, abelian-homeomorphism-group, compact, normal, ~finite-homeomorphism-group]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.fixed_compact_normal
---
## Statement

Every homeomorphism of a compact normal [Artinian](../properties/artinian.md)
T₀ space with infinite abelian homeomorphism group has a fixed point.

## Proof

Take a [path component preserved by all homeomorphisms](artinian-abelian-invariant-component.md).
The space is Alexandrov, so path components coincide with connected
components and the space is a P-space. The chosen component is
closed and therefore compact. It has a
[closed point](compact-t0-nonempty-implies-has-closed-point.md).
It is [ultraconnected](normal-p-space-ultraconnected-components.md),
so this closed point is unique and every homeomorphism fixes it.
$\blacksquare$

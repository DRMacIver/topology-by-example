---
name: A space that has open components and is a Stone space has a torsion homeomorphism group
kind: implication
hypotheses:
- open-components
- stone-space
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T369
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T369 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is a Stone space](../properties/stone-space.md), then $X$ [has a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).

## Proof

$X$ [is totally disconnected](stone-space-implies-totally-disconnected.md), [is discrete](open-components-totally-disconnected-implies-discrete.md), and [is compact](stone-space-implies-compact.md). It follows that $X$ [is finite](discrete-compact-implies-finite.md) and [has a finite homeomorphism group](finite-implies-finite-homeomorphism-group.md).

Thus $X$ [has a torsion homeomorphism group](finite-homeo-implies-torsion-homeo.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has open components and is a Stone space.
* [The circle](../spaces/circle/index.md) has open components and does not have a torsion homeomorphism group.
* [The Cantor set](../spaces/cantor-set/index.md) is a Stone space and does not have a torsion homeomorphism group.

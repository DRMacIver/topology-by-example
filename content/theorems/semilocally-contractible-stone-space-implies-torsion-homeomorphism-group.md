---
name: A space that is semilocally contractible and a Stone space has a torsion homeomorphism group
kind: implication
hypotheses:
- semilocally-contractible
- stone-space
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T531
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T531 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is a Stone space](../properties/stone-space.md), then $X$ [has a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](stone-space-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is compact](stone-space-implies-compact.md), and [is finite](discrete-compact-implies-finite.md).

It follows that $X$ [has a finite homeomorphism group](finite-implies-finite-homeomorphism-group.md). Thus $X$ [has a torsion homeomorphism group](finite-homeo-implies-torsion-homeo.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is a Stone space.
* [The real line](../spaces/real-line/index.md) is semilocally contractible and does not have a torsion homeomorphism group.
* [The Cantor set](../spaces/cantor-set/index.md) is a Stone space and does not have a torsion homeomorphism group.

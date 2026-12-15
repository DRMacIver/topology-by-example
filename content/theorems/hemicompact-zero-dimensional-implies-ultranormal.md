---
name: A space that is hemicompact and zero-dimensional is ultranormal
kind: implication
hypotheses:
- hemicompact
- zero-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T298
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T298 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is hemicompact](../properties/hemicompact.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is σ-compact](hemicompact-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is hemicompact and is not ultranormal.
* [The Cantor set](../spaces/cantor-set/index.md) is hemicompact and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not ultranormal and is zero-dimensional.

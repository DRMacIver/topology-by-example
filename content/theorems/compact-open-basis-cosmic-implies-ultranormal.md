---
name: A space that has a basis of compact open sets and is cosmic is ultranormal
kind: implication
hypotheses:
- compact-open-basis
- cosmic
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T766
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T766 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a basis of compact open sets](../properties/compact-open-basis.md) and [is cosmic](../properties/cosmic.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is regular Hausdorff](cosmic-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is zero-dimensional](compact-open-basis-regular-implies-zero-dimensional.md). It follows that $X$ [has a countable network](cosmic-implies-countable-network.md), [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md), and [is Lindelöf](hereditarily-lindelof-implies-lindelof.md).

It follows that $X$ [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) has a basis of compact open sets and is cosmic.
* [The uncountable cofinite-plus-generic spectrum](../spaces/spec-reals/index.md) has a basis of compact open sets and is not ultranormal.
* [The circle](../spaces/circle/index.md) is cosmic and is not ultranormal.

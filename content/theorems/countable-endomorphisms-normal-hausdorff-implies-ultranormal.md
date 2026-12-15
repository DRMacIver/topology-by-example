---
name: A space that has countably many continuous self-maps and is normal Hausdorff is ultranormal
kind: implication
hypotheses:
- countable-endomorphisms
- normal-hausdorff
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T482
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T482 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is normal Hausdorff](../properties/normal-hausdorff.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](normal-hausdorff-implies-normal.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is R₁](t2-implies-r1.md). It follows that $X$ [is R₀](r1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is countable](countable-endomorphisms-implies-countable.md).

It follows that $X$ [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md), [is zero-dimensional](completely-regular-less-than-continuum-implies-zero-dimensional.md), and [is Lindelöf](countable-implies-lindelof.md). It follows that $X$ [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).

Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has countably many continuous self-maps and is normal Hausdorff.
* [The pseudocircle](../spaces/pseudocircle/index.md) has countably many continuous self-maps and is not ultranormal.
* [The circle](../spaces/circle/index.md) is normal Hausdorff and is not ultranormal.

---
name: A space that is $LC$ and zero-dimensional is a Baire space
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: baire
status: lean
lean: TopologyByExample.ForbiddenTriples.T100
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T100 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is a Baire space](../properties/baire.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md). It follows that $X$ [is locally compact](alexandrov-implies-locally-compact.md), [is completely regular](zero-dimensional-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md).

It follows that $X$ [is well-filtered](regular-implies-well-filtered.md). Thus $X$ [is a Baire space](locally-compact-well-filtered-implies-baire.md). $\blacksquare$

## Examples

* [The Scott topology on the real line](../spaces/real-scott/index.md) is not a Baire space and is $LC$.
* [The space of rational numbers](../spaces/rationals/index.md) is not a Baire space and is zero-dimensional.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.

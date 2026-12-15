---
name: A space that is $LC$ and zero-dimensional is para-Lindelöf
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: para-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T080
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T080 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is para-Lindelöf](../properties/para-lindelof.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is paracompact](locally-connected-zero-dimensional-implies-paracompact.md). Thus $X$ [is para-Lindelöf](paracompact-implies-para-lindelof.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is $LC$ and is not para-Lindelöf.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not para-Lindelöf and is zero-dimensional.

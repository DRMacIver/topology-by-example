---
name: A space that has open components and is a Stone space has no nontrivial convergent sequence
kind: implication
hypotheses:
- open-components
- stone-space
conclusion: ~has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.ForbiddenTriples.T293
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T293 _ _ hn h1 h2)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is a Stone space](../properties/stone-space.md), then $X$ [has no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

$X$ [is totally disconnected](stone-space-implies-totally-disconnected.md), [is discrete](open-components-totally-disconnected-implies-discrete.md), and [is compact](stone-space-implies-compact.md). It follows that $X$ [is finite](discrete-compact-implies-finite.md).

Thus $X$ [has no nontrivial convergent sequence](finite-implies-not-has-nontrivial-convergent-sequence.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has a nontrivial convergent sequence and has open components.
* [The Cantor set](../spaces/cantor-set/index.md) has a nontrivial convergent sequence and is a Stone space.
* [The empty space](../spaces/empty-space/index.md) has open components and is a Stone space.

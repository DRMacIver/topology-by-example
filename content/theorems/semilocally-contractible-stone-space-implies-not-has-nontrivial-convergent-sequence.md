---
name: A space that is semilocally contractible and a Stone space has no nontrivial convergent sequence
kind: implication
hypotheses:
- semilocally-contractible
- stone-space
conclusion: ~has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.ForbiddenTriples.T456
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T456 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is a Stone space](../properties/stone-space.md), then $X$ [has no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](stone-space-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is compact](stone-space-implies-compact.md), and [is finite](discrete-compact-implies-finite.md).

Thus $X$ [has no nontrivial convergent sequence](finite-implies-not-has-nontrivial-convergent-sequence.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) has a nontrivial convergent sequence and is semilocally contractible.
* [The Cantor set](../spaces/cantor-set/index.md) has a nontrivial convergent sequence and is a Stone space.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is a Stone space.

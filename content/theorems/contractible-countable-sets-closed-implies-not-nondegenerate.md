---
name: A space that is contractible and has all countable subsets closed is degenerate
kind: implication
hypotheses:
- contractible
- countable-sets-closed
conclusion: ~nondegenerate
status: lean
lean: TopologyByExample.ForbiddenTriples.T363
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T363 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is contractible](../properties/contractible.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [is degenerate](../properties/nondegenerate.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

Thus $X$ [is degenerate](nondegenerate-implies-not-subsingleton.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is contractible and has all countable subsets closed.
* [The real line](../spaces/real-line/index.md) is contractible and is nondegenerate.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and is nondegenerate.

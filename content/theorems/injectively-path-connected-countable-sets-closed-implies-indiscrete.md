---
name: A space that is injectively path connected and has all countable subsets closed is indiscrete
kind: implication
hypotheses:
- injectively-path-connected
- countable-sets-closed
conclusion: indiscrete
status: lean
lean: TopologyByExample.ForbiddenTriples.T237
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T237 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is injectively path connected](../properties/injectively-path-connected.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [is indiscrete](../properties/indiscrete.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [has no nontrivial convergent sequence](sequentially-discrete-implies-not-has-nontrivial-convergent-sequence.md), and [has at most one point](injectively-path-connected-no-nontrivial-convergent-sequence-implies-subsingleton.md). Thus $X$ [is indiscrete](subsingleton-implies-indiscrete.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is injectively path connected and has all countable subsets closed.
* [The circle](../spaces/circle/index.md) is injectively path connected and is not indiscrete.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and is not indiscrete.

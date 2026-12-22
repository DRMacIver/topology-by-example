---
name: A space that is injectively path connected and has all countable subsets closed has an abelian homeomorphism group
kind: implication
hypotheses:
- injectively-path-connected
- countable-sets-closed
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T806
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T806 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is injectively path connected](../properties/injectively-path-connected.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [has an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [has no nontrivial convergent sequence](sequentially-discrete-implies-not-has-nontrivial-convergent-sequence.md), and [has at most one point](injectively-path-connected-no-nontrivial-convergent-sequence-implies-subsingleton.md). Thus $X$ [has an abelian homeomorphism group](subsingleton-implies-abelian-homeomorphism-group.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) does not have an abelian homeomorphism group and is injectively path connected.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have an abelian homeomorphism group and has all countable subsets closed.
* [The empty space](../spaces/empty-space/index.md) is injectively path connected and has all countable subsets closed.

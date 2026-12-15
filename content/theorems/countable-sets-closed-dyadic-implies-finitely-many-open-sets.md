---
name: A space that has all countable subsets closed and is dyadic has finitely many open sets
kind: implication
hypotheses:
- countable-sets-closed
- dyadic
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.ForbiddenTriples.T394
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T394 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is dyadic](../properties/dyadic.md), then $X$ [has finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [has no nontrivial convergent sequence](sequentially-discrete-implies-not-has-nontrivial-convergent-sequence.md), and [is finite](dyadic-infinite-implies-has-nontrivial-convergent-sequence.md). Thus $X$ [has finitely many open sets](finite-implies-finitely-many-open-sets.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is dyadic.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and does not have finitely many open sets.
* [The circle](../spaces/circle/index.md) is dyadic and does not have finitely many open sets.

---
name: A space that is contractible and has all countable subsets closed has an abelian homeomorphism group
kind: implication
hypotheses:
- contractible
- countable-sets-closed
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T827
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T827 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is contractible](../properties/contractible.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [has an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

Thus $X$ [has an abelian homeomorphism group](subsingleton-implies-abelian-homeomorphism-group.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) does not have an abelian homeomorphism group and is contractible.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have an abelian homeomorphism group and has all countable subsets closed.
* [The one-point space](../spaces/one-point-space/index.md) is contractible and has all countable subsets closed.

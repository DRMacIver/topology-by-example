---
name: A space that has all countable subsets closed and is weakly contractible has an abelian homeomorphism group
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T530
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T530 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

Thus $X$ [has an abelian homeomorphism group](subsingleton-implies-abelian-homeomorphism-group.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have an abelian homeomorphism group and has all countable subsets closed.
* [The real line](../spaces/real-line/index.md) does not have an abelian homeomorphism group and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.

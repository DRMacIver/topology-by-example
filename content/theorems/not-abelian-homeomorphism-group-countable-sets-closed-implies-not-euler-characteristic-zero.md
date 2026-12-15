---
name: A space that does not have an abelian homeomorphism group and has all countable subsets closed does not have vanishing Euler characteristic
kind: implication
hypotheses:
- ~abelian-homeomorphism-group
- countable-sets-closed
conclusion: ~euler-characteristic-zero
status: lean
lean: TopologyByExample.ForbiddenTriples.T802
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T802 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [does not have an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [does not have vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [has at least two points](subsingleton-implies-abelian-homeomorphism-group.md). It follows that $X$ [is not path connected](totally-path-disconnected-path-connected-implies-subsingleton.md).

Since $X$ is not path connected, it is nonempty. Thus $X$ [does not have vanishing Euler characteristic](nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have an abelian homeomorphism group and has all countable subsets closed.
* [The circle](../spaces/circle/index.md) does not have an abelian homeomorphism group and has vanishing Euler characteristic.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and has vanishing Euler characteristic.

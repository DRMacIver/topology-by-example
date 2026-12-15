---
name: A space that has all countable subsets closed and is not discrete does not have vanishing Euler characteristic
kind: implication
hypotheses:
- countable-sets-closed
- ~discrete
conclusion: ~euler-characteristic-zero
status: lean
lean: TopologyByExample.ForbiddenTriples.T220
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T220 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is not discrete](../properties/discrete.md), then $X$ [does not have vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md) and [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). Since $X$ is not discrete, it is nonempty.

Thus $X$ [does not have vanishing Euler characteristic](nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not discrete.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and has vanishing Euler characteristic.
* [The circle](../spaces/circle/index.md) is not discrete and has vanishing Euler characteristic.

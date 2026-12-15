---
name: A space that has all countable subsets closed and is weakly contractible has a finite homeomorphism group
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: finite-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T403
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T403 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has a finite homeomorphism group](../properties/finite-homeomorphism-group.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

Thus $X$ [has a finite homeomorphism group](subsingleton-implies-finite-homeomorphism-group.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and does not have a finite homeomorphism group.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.
* [The real line](../spaces/real-line/index.md) does not have a finite homeomorphism group and is weakly contractible.

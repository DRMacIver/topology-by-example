---
name: A space that is punctiform and weakly contractible has a countable homeomorphism group
kind: implication
hypotheses:
- punctiform
- weakly-contractible
conclusion: countable-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T385
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T385 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has a countable homeomorphism group](../properties/countable-homeomorphism-group.md).

## Proof

$X$ [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). Thus $X$ [has a countable homeomorphism group](subsingleton-implies-countable-homeomorphism-group.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) does not have a countable homeomorphism group and is punctiform.
* [The real line](../spaces/real-line/index.md) does not have a countable homeomorphism group and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly contractible.

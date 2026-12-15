---
name: A space that is punctiform and weakly contractible has an abelian homeomorphism group
kind: implication
hypotheses:
- punctiform
- weakly-contractible
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T367
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T367 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

$X$ [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). Thus $X$ [has an abelian homeomorphism group](subsingleton-implies-abelian-homeomorphism-group.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) does not have an abelian homeomorphism group and is punctiform.
* [The real line](../spaces/real-line/index.md) does not have an abelian homeomorphism group and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly contractible.

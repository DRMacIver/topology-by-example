---
name: A space that has vanishing Euler characteristic and is hereditarily connected is ω-Rothberger
kind: implication
hypotheses:
- euler-characteristic-zero
- hereditarily-connected
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.T090
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T090 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has vanishing Euler characteristic](../properties/euler-characteristic-zero.md) and [is hereditarily connected](../properties/hereditarily-connected.md), then $X$ [is ω-Rothberger](../properties/omega-rothberger.md).

## Proof

$X$ [is not rationally acyclic](rationally-acyclic-implies-not-euler-characteristic-zero.md), [is not contractible](contractible-implies-rationally-acyclic.md), and [is empty](hereditarily-connected-not-empty-space-property-implies-contractible.md). It follows that $X$ [has at most one point](empty-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is countable. Thus $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has vanishing Euler characteristic and is hereditarily connected.
* [The circle](../spaces/circle/index.md) has vanishing Euler characteristic and is not ω-Rothberger.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is hereditarily connected and is not ω-Rothberger.

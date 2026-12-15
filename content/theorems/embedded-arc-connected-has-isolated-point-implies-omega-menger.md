---
name: A space that is connected by embedded arcs and has an isolated point is ω-Menger
kind: implication
hypotheses:
- embedded-arc-connected
- has-isolated-point
conclusion: omega-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T093
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T093 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [has an isolated point](../properties/has-isolated-point.md), then $X$ [is ω-Menger](../properties/omega-menger.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is T₁](embedded-arc-connected-implies-t1.md) and [has at most one point](connected-t1-has-isolated-point-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is countable. It follows that $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md).

Thus $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is connected by embedded arcs and has an isolated point.
* [Deleted radius topology](../spaces/deleted-radius/index.md) is connected by embedded arcs and is not ω-Menger.
* [The first uncountable ordinal](../spaces/omega-one/index.md) has an isolated point and is not ω-Menger.

---
name: A space that is connected by embedded arcs and has an isolated point is Markov k-Menger
kind: implication
hypotheses:
- embedded-arc-connected
- has-isolated-point
conclusion: markov-k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T387
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T387 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [has an isolated point](../properties/has-isolated-point.md), then $X$ [is Markov k-Menger](../properties/markov-k-menger.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is T₁](embedded-arc-connected-implies-t1.md) and [has at most one point](connected-t1-has-isolated-point-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is hemicompact. It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

Thus $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is connected by embedded arcs and has an isolated point.
* [The long ray](../spaces/long-ray/index.md) is connected by embedded arcs and is not Markov k-Menger.
* [The first uncountable ordinal](../spaces/omega-one/index.md) has an isolated point and is not Markov k-Menger.

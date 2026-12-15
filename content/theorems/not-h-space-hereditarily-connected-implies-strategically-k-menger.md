---
name: A space that does not admit an H-space structure and is hereditarily connected is strategically k-Menger
kind: implication
hypotheses:
- ~h-space
- hereditarily-connected
conclusion: strategically-k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T226
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T226 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [does not admit an H-space structure](../properties/h-space.md) and [is hereditarily connected](../properties/hereditarily-connected.md), then $X$ [is strategically k-Menger](../properties/strategically-k-menger.md).

## Proof

$X$ [is empty](hereditarily-connected-not-empty-space-property-implies-h-space.md) and [has at most one point](empty-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is hemicompact.

It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md) and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md). Thus $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) does not admit an H-space structure and is hereditarily connected.
* [The uncountable bouquet of circles](../spaces/uncountable-bouquet/index.md) does not admit an H-space structure and is not strategically k-Menger.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is hereditarily connected and is not strategically k-Menger.

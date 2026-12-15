---
name: A space that is almost discrete and σ-connected is ω-Menger
kind: implication
hypotheses:
- almost-discrete
- sigma-connected
conclusion: omega-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T548
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T548 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is σ-connected](../properties/sigma-connected.md), then $X$ [is ω-Menger](../properties/omega-menger.md).

## Proof

$X$ [is completely normal](almost-discrete-implies-completely-normal.md), [is normal](completely-normal-implies-normal.md), and [is connected](sigma-connected-implies-connected.md). It follows that $X$ [is scattered](almost-discrete-implies-scattered.md), [is strongly connected](completely-normal-connected-scattered-implies-strongly-connected.md), and [is ultraconnected](normal-strongly-connected-implies-ultraconnected.md).

It follows that $X$ [is a door space](almost-discrete-implies-door.md). Since $X$ is almost discrete, it is nonempty.

It follows that $X$ [has a closed point](door-implies-has-closed-point.md), [is compact](ultraconnected-has-closed-point-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md). It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), and [is k-Menger](strategically-k-menger-implies-k-menger.md). Thus $X$ [is ω-Menger](k-menger-implies-omega-menger.md). $\blacksquare$

## Examples

* [The post office metric space](../spaces/post-office-metric/index.md) is almost discrete and is not ω-Menger.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and is σ-connected.
* [Deleted radius topology](../spaces/deleted-radius/index.md) is not ω-Menger and is σ-connected.

---
name: A space that is almost discrete and biconnected is ω-Menger
kind: implication
hypotheses:
- almost-discrete
- biconnected
conclusion: omega-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T758
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T758 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is biconnected](../properties/biconnected.md), then $X$ [is ω-Menger](../properties/omega-menger.md).

## Proof

$X$ [is completely normal](almost-discrete-implies-completely-normal.md), [is normal](completely-normal-implies-normal.md), and [is scattered](almost-discrete-implies-scattered.md). It follows that $X$ [is strongly connected](biconnected-scattered-implies-strongly-connected.md), [is ultraconnected](normal-strongly-connected-implies-ultraconnected.md), and [is a door space](almost-discrete-implies-door.md).

Since $X$ is almost discrete, it is nonempty. It follows that $X$ [has a closed point](door-implies-has-closed-point.md), [is compact](ultraconnected-has-closed-point-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md).

It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md). It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), and [is k-Menger](strategically-k-menger-implies-k-menger.md).

Thus $X$ [is ω-Menger](k-menger-implies-omega-menger.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and is biconnected.
* [The post office metric space](../spaces/post-office-metric/index.md) is almost discrete and is not ω-Menger.
* [The ultrafilter bridge tree over the Tychonoff plank](../spaces/bridge-tree-plank/index.md) is biconnected and is not ω-Menger.

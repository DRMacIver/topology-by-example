---
name: A space that is embeddable in Euclidean space and Markov Rothberger is ultranormal
kind: implication
hypotheses:
- embeddable-in-euclidean-space
- markov-rothberger
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T176
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T176 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is metrizable](embeddable-in-euclidean-space-implies-metrizable.md), [is perfectly normal](metrizable-implies-perfectly-normal.md), and [is monotonically normal](metrizable-implies-monotonically-normal.md). It follows that $X$ [is T₁](monotonically-normal-implies-t1.md), [has $G_\delta$ points](perfectly-normal-t1-implies-gdelta-points.md), and [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md).

It follows that $X$ [is countable](strategically-rothberger-gdelta-points-implies-countable.md), [is paracompact](metrizable-implies-paracompact.md), and [is regular](metrizable-implies-regular.md). It follows that $X$ [is normal](paracompact-regular-implies-normal.md), [is R₀](perfectly-normal-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is zero-dimensional](countable-completely-regular-implies-zero-dimensional.md), [is second countable](embeddable-in-euclidean-space-implies-second-countable.md), and [is Lindelöf](second-countable-implies-lindelof.md). It follows that $X$ [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).

Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is embeddable in Euclidean space and is Markov Rothberger.
* [The real line](../spaces/real-line/index.md) is embeddable in Euclidean space and is not ultranormal.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is Markov Rothberger and is not ultranormal.

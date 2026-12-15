---
name: A space that is a $k_{\omega,3}$-space and Markov Rothberger is hereditarily paracompact
kind: implication
hypotheses:
- k-omega-3-space
- markov-rothberger
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T128
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T128 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md).

It follows that $X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md), [is Rothberger](strategically-rothberger-implies-rothberger.md), and [is Menger](rothberger-implies-menger.md). It follows that $X$ [is Lindelöf](menger-implies-lindelof.md), [is paracompact](regular-lindelof-implies-paracompact.md), and [is countable](t1-markov-rothberger-implies-countable.md).

It follows that $X$ [is perfectly normal](countable-t1-normal-implies-perfectly-normal.md). Thus $X$ [is hereditarily paracompact](paracompact-perfectly-normal-implies-hereditarily-paracompact.md). $\blacksquare$

## Examples

* [Helly space](../spaces/helly-space/index.md) is not hereditarily paracompact and is a $k_{\omega,3}$-space.
* [The gap grid](../spaces/gap-grid/index.md) is not hereditarily paracompact and is Markov Rothberger.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is Markov Rothberger.

---
name: A space that is a $k_{\omega,3}$-space and Markov Rothberger is ultranormal
kind: implication
hypotheses:
- k-omega-3-space
- markov-rothberger
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T794
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T794 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is countable](t1-markov-rothberger-implies-countable.md), [is normal](normal-hausdorff-implies-normal.md), and [is R₁](t2-implies-r1.md).

It follows that $X$ [is R₀](r1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is zero-dimensional](countable-completely-regular-implies-zero-dimensional.md). It follows that $X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md), [is Rothberger](strategically-rothberger-implies-rothberger.md), and [is Menger](rothberger-implies-menger.md).

It follows that $X$ [is Lindelöf](menger-implies-lindelof.md) and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is Markov Rothberger.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not ultranormal.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is Markov Rothberger and is not ultranormal.

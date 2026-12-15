---
name: A space that is a $k_{\omega,3}$-space and Markov Rothberger is finite-dimensional
kind: implication
hypotheses:
- k-omega-3-space
- markov-rothberger
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T102
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T102 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is finite-dimensional](../properties/finite-dimensional.md).

## Proof

$X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md), [is Rothberger](strategically-rothberger-implies-rothberger.md), and [is Menger](rothberger-implies-menger.md). It follows that $X$ [is Lindelöf](menger-implies-lindelof.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md).

It follows that $X$ [is T₁](t2-implies-t1.md), [is countable](t1-markov-rothberger-implies-countable.md), and [is normal](normal-hausdorff-implies-normal.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is zero-dimensional](countable-completely-regular-implies-zero-dimensional.md) and [has dimension at most one](zero-dimensional-lindelof-implies-dim-at-most-one.md). Thus $X$ [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md). $\blacksquare$

## Examples

* [The Hilbert cube](../spaces/hilbert-cube/index.md) is not finite-dimensional and is a $k_{\omega,3}$-space.
* [The coherent row fan](../spaces/coherent-fan/index.md) is not finite-dimensional and is Markov Rothberger.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is Markov Rothberger.

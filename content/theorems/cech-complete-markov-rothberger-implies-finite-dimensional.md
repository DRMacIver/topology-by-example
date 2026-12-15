---
name: A space that is Čech complete and Markov Rothberger is finite-dimensional
kind: implication
hypotheses:
- cech-complete
- markov-rothberger
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T877
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T877 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is Čech complete](../properties/cech-complete.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is finite-dimensional](../properties/finite-dimensional.md).

## Proof

$X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md), [is Rothberger](strategically-rothberger-implies-rothberger.md), and [is Menger](rothberger-implies-menger.md). It follows that $X$ [is Lindelöf](menger-implies-lindelof.md), [is Tychonoff](cech-complete-implies-tychonoff-space.md), and [is Hausdorff](tychonoff-implies-t2.md).

It follows that $X$ [is T₁](t2-implies-t1.md), [is countable](t1-markov-rothberger-implies-countable.md), and [is completely regular](tychonoff-implies-completely-regular.md). It follows that $X$ [is zero-dimensional](countable-completely-regular-implies-zero-dimensional.md) and [has dimension at most one](zero-dimensional-lindelof-implies-dim-at-most-one.md).

Thus $X$ [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md). $\blacksquare$

## Examples

* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is Čech complete and is not finite-dimensional.
* [The empty space](../spaces/empty-space/index.md) is Čech complete and is Markov Rothberger.
* [The coherent row fan](../spaces/coherent-fan/index.md) is not finite-dimensional and is Markov Rothberger.

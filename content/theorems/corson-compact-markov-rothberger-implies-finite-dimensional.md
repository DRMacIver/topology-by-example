---
name: A space that is Corson compact and Markov Rothberger is finite-dimensional
kind: implication
hypotheses:
- corson-compact
- markov-rothberger
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T752
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T752 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is Corson compact](../properties/corson-compact.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is finite-dimensional](../properties/finite-dimensional.md).

## Proof

$X$ [is compact](corson-compact-implies-compact.md), [is σ-compact](compact-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is Hausdorff](corson-compact-implies-t2.md), [is T₁](t2-implies-t1.md), and [is countable](t1-markov-rothberger-implies-countable.md).

It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). It follows that $X$ [is zero-dimensional](countable-locally-compact-t2-implies-zero-dimensional.md) and [has dimension at most one](zero-dimensional-lindelof-implies-dim-at-most-one.md).

Thus $X$ [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md). $\blacksquare$

## Examples

* [The Hilbert cube](../spaces/hilbert-cube/index.md) is Corson compact and is not finite-dimensional.
* [The empty space](../spaces/empty-space/index.md) is Corson compact and is Markov Rothberger.
* [The coherent row fan](../spaces/coherent-fan/index.md) is not finite-dimensional and is Markov Rothberger.

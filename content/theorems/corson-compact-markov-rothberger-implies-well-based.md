---
name: A space that is Corson compact and Markov Rothberger is well-based
kind: implication
hypotheses:
- corson-compact
- markov-rothberger
conclusion: well-based
status: lean
lean: TopologyByExample.ForbiddenTriples.T751
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T751 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is Corson compact](../properties/corson-compact.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is well-based](../properties/well-based.md).

## Proof

$X$ [is Hausdorff](corson-compact-implies-t2.md), [is T₁](t2-implies-t1.md), and [is countable](t1-markov-rothberger-implies-countable.md). It follows that $X$ [is KC](t2-implies-kc.md), [is well-filtered](kc-implies-well-filtered.md), and [is compact](corson-compact-implies-compact.md).

It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). It follows that $X$ [is first countable](countable-well-filtered-locally-compact-implies-first-countable.md).

Thus $X$ [is well-based](first-countable-implies-well-based.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is Corson compact and is Markov Rothberger.
* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) is Corson compact and is not well-based.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is Markov Rothberger and is not well-based.

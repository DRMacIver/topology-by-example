---
name: Nondegenerate locally connected T₁ biconnected spaces below every measurable cardinal are not Baire
kind: implication
hypotheses: [t1, nondegenerate, biconnected, locally-connected, below-measurable]
conclusion: ~baire
status: lean
lean: TopologyByExample.not_baireSpace_of_belowMeasurable_locallyConnected_biconnected
---
## Statement

No [nondegenerate](../properties/nondegenerate.md),
[locally connected](../properties/locally-connected.md),
[T₁](../properties/t1.md), [biconnected](../properties/biconnected.md) space
of [cardinality below every measurable cardinal](../properties/below-measurable.md)
is [Baire](../properties/baire.md).

## Proof

Let $X$ be such a space. It is
[hyperconnected](t1-locally-connected-biconnected-implies-hyperconnected.md).
Every nonempty open set is therefore dense. Moreover, each dense subset of $X$
is connected, since it meets the intersection of any two nonempty open sets.
It has at least two points, since singletons are closed.

For every $A\subseteq X$, exactly one of $A$ and its complement is dense.
Indeed, if $A$ is not dense, $X\setminus\overline A$ is a nonempty open set
in its complement. If both were dense, they would partition $X$ into two
nondegenerate connected sets, contrary to biconnectedness.

Thus every dense set contains a dense open set, obtained by taking the
complement of the closure of its complement. If $X$ were Baire, every
countable intersection of dense sets would therefore be dense. Hence the
dense sets would form a countably complete ultrafilter containing no
singleton, contradicting the cardinality hypothesis. $\blacksquare$

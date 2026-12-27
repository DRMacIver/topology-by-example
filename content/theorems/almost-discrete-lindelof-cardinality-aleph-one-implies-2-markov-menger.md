---
name: 'Two-move strategies for almost discrete Lindelöf spaces'
kind: implication
hypotheses: [almost-discrete, lindelof, cardinality-aleph-one]
conclusion: 2-markov-menger
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.two_markov_aleph_one
---
## Statement

An [almost discrete](../properties/almost-discrete.md)
Lindelöf space $X$ of cardinality $\aleph_1$ is
[2-Markov Menger](../properties/2-markov-menger.md).

## Proof

Give the underlying set of $X$ the discrete topology and form
its [one-point Lindelöfication](../spaces/fortissimo-aleph-one/index.md).
Send the added point to the nonisolated point $p$ of $X$ and
each old point to itself. This surjection is continuous. Each
open neighbourhood of $p$ has countable complement, since the
complement is discrete and Lindelöf.

Pull each cover of $X$ back along the surjection, apply the
[winning strategy](../spaces/fortissimo-aleph-one/2-markov-menger.md),
and take the corresponding sets of the original cover.
Surjectivity makes this choice unambiguous and ensures that it
covers $X$ over the course of the play. The strategy uses only
the turn number and the two most recent covers. $\blacksquare$

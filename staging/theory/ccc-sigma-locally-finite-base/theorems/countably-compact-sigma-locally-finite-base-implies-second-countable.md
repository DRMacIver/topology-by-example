---
name: Countably compact spaces with a σ-locally finite base are second countable
kind: implication
hypotheses: [countably-compact, sigma-locally-finite-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md) space with a
[σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Write the base as a countable union of locally finite families and discard
the empty set. If one family were infinite, choose distinct members
$U_0,U_1,\ldots$ and a point $x_n\in U_n$ for each $n$.
Countable compactness gives the sequence $(x_n)$ a cluster point $x$.
Every neighbourhood of $x$ contains $x_n$ for infinitely many indices $n$,
so it meets infinitely many distinct members of the family. This contradicts
local finiteness at $x$. Each family is therefore finite, and their union is a
countable base. $\blacksquare$

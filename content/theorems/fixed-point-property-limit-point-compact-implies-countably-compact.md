---
name: Countable compactness from limit point compactness and the fixed-point property
kind: implication
hypotheses: [fixed-point-property, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.FixedPointProperty.countablyCompact_of_limitPointCompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md) space with the
[fixed-point property](../properties/fixed-point-property.md)
is [countably compact](../properties/countably-compact.md).

## Proof

By the [fixed-point property](fixed-point-property-closed-specialization.md),
every $x\in X$ specialises to a closed point.
Suppose a countable open cover $(U_n)$ has no finite subcover.
For each $n$ choose a point outside $U_0\cup\cdots\cup U_n$ and let
$p_n$ be a closed specialisation of it. Then $p_n$ too lies outside
this union.

Each $U_k$ contains only finitely many terms, so the range of the
sequence is infinite. Yet at any $x\in U_k$ we can delete from $U_k$
all the $p_n$ it contains other than $x$. Since these are closed points,
this leaves a neighbourhood of $x$ witnessing that $x$ is not an
accumulation point of the range. This contradicts limit point compactness. $\blacksquare$

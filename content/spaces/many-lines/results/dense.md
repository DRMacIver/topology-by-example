---
name: A lower bound on the size of dense sets
order: 1
status: lean
lean: TopologyByExample.ManyLines.dense_card
---
## Statement

Every dense subset of the [sum](../index.md) has cardinality
greater than $2^{\mathfrak c}$.

## Proof

The summands are nonempty and open, so a dense set meets each one.
Sending each point of the dense set to the first index $A$ of its
summand gives a surjection onto $\mathcal P(\mathcal P(\mathbb R))$.
By Cantor's theorem this set has cardinality strictly greater than
$|\mathcal P(\mathbb R)|=2^{\mathfrak c}$. $\blacksquare$

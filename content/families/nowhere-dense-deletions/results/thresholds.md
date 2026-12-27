---
name: 'Four equivalent conditions'
order: 25
status: lean
lean: TopologyByExample.ThinDeletion.consequences
when: [polish, uncountable]
---
## Statement

For uncountable Polish $X$, each of the following conditions
on $X_\kappa$ is equivalent to $\mathfrak c\le\kappa$.

- It has countable tightness.
- It is nodec.
- Every closed set is a $G_\delta$.
- It contains a closed discrete set of size $\mathfrak c$.

## Proof

The [nowhere dense Cantor copy](cantor.md) and the
[cardinality](../values/cardinality-c.md) show that the deletion
bound covers every nowhere dense set precisely at
$\mathfrak c\le\kappa$. This handles
[tightness](tightness.md) and [nodec](nodec.md).
The [$G_\delta$ property](gdelta.md) has the same threshold.
For the last condition the [extent computation](covering.md)
supplies both the upper bound below the threshold and the
required witness at or above it. $\blacksquare$

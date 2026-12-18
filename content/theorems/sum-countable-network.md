---
name: A disjoint sum has a countable network iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: countable-network
status: lean
lean: TopologyByExample.SumExtendedTransfers.countableNetwork_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has a [countable network](../properties/countable-network.md) if and only if both $X$ and $Y$ do.

## Proof

*If $X$ and $Y$ have countable networks.* The union of a countable network for $X$ and a countable network for $Y$ is a countable network for $X \sqcup Y$.

*If $X \sqcup Y$ has a countable network.* Intersecting the members of a countable network for $X \sqcup Y$ with $X$ yields a countable network for $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$

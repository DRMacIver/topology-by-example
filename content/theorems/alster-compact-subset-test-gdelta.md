---
name: Testing $G_\delta$ covers on compact subsets of Alster spaces
kind: general
concerns: {properties: [alster, compact]}
status: lean
lean: TopologyByExample.Alster.countablyCovered
---
## Statement

Let $X$ be [Alster](../properties/alster.md). Suppose $\mathcal G$ is a family of $G_\delta$
sets in $X$ and each [compact](../properties/compact.md) subset
of $X$ is covered by countably many members of $\mathcal G$.
Then countably many members cover $X$.

## Proof

Consider all $G_\delta$ sets that are covered by countably many
members of $\mathcal G$. By the [enlargement lemma](compact-gdelta-intermediate.md)
each compact subset lies in one of these sets.
Apply the [compact-set form of the Alster condition](alster-compact-gdelta-covers.md).
The countably many resulting sets cover $X$. Take the union of
their countable covering families from $\mathcal G$. $\blacksquare$

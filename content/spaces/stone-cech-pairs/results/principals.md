---
name: Density of the principal ultrafilters
order: 3
status: lean
lean: TopologyByExample.StoneCechPairs.dense_principals
---
## Statement

The set $\{p_n:n\in\mathbb N\}$ is dense in $X$.

## Proof

Every nonempty open subset of $X$ meets $Q$ in a nonempty open set.
This trace contains a basic open set $\{p\in Q:A\in p\}$ for some
nonempty $A\subseteq\mathbb N$. For any $n\in A$ this basic open set
contains $p_n$. $\blacksquare$

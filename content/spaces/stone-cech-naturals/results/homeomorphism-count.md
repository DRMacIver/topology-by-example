---
name: Number of homeomorphisms
status: lean
lean: TopologyByExample.StoneCechNaturals.homeo_card
order: 6
---
## Statement

There are exactly $\mathfrak c$ homeomorphisms of $\beta\mathbb N$.

## Proof

By the [extension theorem](homeomorphisms.md) it suffices to count permutations of $\mathbb N$. Their graphs are subsets of the countable set $\mathbb N^2$, giving the upper bound. Independently interchanging or fixing the elements of each pair $\{2n,2n+1\}$ gives $2^{\aleph_0}$ distinct permutations. $\blacksquare$

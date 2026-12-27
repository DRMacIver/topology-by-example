---
name: 'Counting the directions and the fan'
order: 5
when: [bounded]
status: lean
lean: TopologyByExample.SplitSequences.Data.upper
---
## Statement

If $|X|,|F|\le\mathfrak c$, the split sequence fan has
cardinality at most $\mathfrak c$.

## Proof

Each direction is a countable union of finite sets,
by taking its cells below successive levels. There are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ countable subsets of
$X\times\mathbb N$. This bounds the number of limits.
The same bound holds for the tips and for the union of all cells. $\blacksquare$

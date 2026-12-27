---
name: 'Symmetric difference as a continuous group operation'
order: 15
status: lean
lean: TopologyByExample.RankedP.group_of_difference
---
## Statement

Let $\mathcal F$ be a family of sets containing the empty set
and closed under symmetric difference. With the topology of
agreement on countable sets it admits a topological group
structure.

## Proof

Symmetric difference is addition of characteristic functions
modulo two. It has identity $\varnothing$ and each element is
its own inverse. Agreement on any given countable test in
each argument ensures agreement on that test in the sum.
Thus the group operation is continuous, as is inversion. $\blacksquare$

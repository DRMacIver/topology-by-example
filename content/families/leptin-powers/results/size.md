---
name: 'Cardinality, density and network weight'
order: 18
status: lean
lean: TopologyByExample.Leptin.size_profile
---
## Statement

The cardinality of $Y$ is $|I|^{|J|}$. Its density and network
weight are both $|I|$.

## Proof

A row has $|I|$ possibilities, since it is a finite subset of the
infinite set $I$. This gives the cardinality. Prescriptions of whole
rows on finite sets of rows give a network, since these conditions
refine all basic neighbourhoods. There are at most $|I|$ prescriptions
as $J$ is countable.

In any fixed row a dense set must collectively occupy every column.
Each array contributes only finitely many columns to that row.
Hence the density is at least $|I|$, and it cannot exceed the
network weight. $\blacksquare$

---
name: 'Equivalent Borel condition'
order: 3
status: lean
lean: TopologyByExample.JonesGraph.hits_iff_borel
references:
  - source: baron-2017-big-graphs
    locator: 'p. 58'
    note: 'The Borel condition for a function to have a big graph.'
---
## Statement

A plane set $S$ meets every closed set with uncountable first projection
if and only if it meets every Borel set $C$ with $|\pi[C]|=\mathfrak c$.

## Proof

*From Borel sets to closed sets.* A closed set is Borel and, if its
first projection is uncountable, that projection has size $\mathfrak c$
by the [compact witness lemma](compact-witness.md).

*From closed sets to Borel sets.* Every Borel subset of the plane is
analytic, so the [analytic intersection condition](analytic.md)
suffices. $\blacksquare$

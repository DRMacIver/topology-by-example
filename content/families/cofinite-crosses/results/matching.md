---
name: A matching is closed discrete
order: 2
status: lean
lean: TopologyByExample.CrossTopology.matching
references:
  - source: karlova-mykhaylyuk-2016-cross
    locator: 'Proposition 2.1'
    note: 'The proposition treats a sequence. Its proof applies to matchings of any cardinality.'
---
## Statement

A set of points with no repeated row or column is closed and discrete.

## Proof

Each of its subsets meets every line in at most one point. Singletons
and the empty set are closed in the cofinite topology, so all these
subsets are closed in the grid. $\blacksquare$

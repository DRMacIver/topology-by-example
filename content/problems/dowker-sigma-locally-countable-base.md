---
name: A Dowker space with a σ-locally countable base
origin: here
status: open
literature_search: 'A search for Dowker spaces and countable paracompactness with restrictions on a base turned up related questions about point-countable and σ-disjoint bases but no answer for σ-locally countable bases.'
properties: [dowker, sigma-locally-countable-base]
combinations: [[dowker, sigma-locally-countable-base]]
references:
  - source: nyikos-2020-classic-iii
    locator: '§5, Classic Problem XI and related problems A and B'
    note: 'Related conditions on a base.'
---
## Statement

Can a [Dowker space](../properties/dowker.md) have a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)?

## Restrictions

Such a base would be [point-countable](../theorems/sigma-locally-countable-base-implies-point-countable-base.md).
If the space were also [σ-discrete](../properties/sigma-discrete.md),
it would have a [σ-disjoint base](../theorems/sigma-discrete-sigma-locally-countable-base-imply-sigma-disjoint-base.md).
These are two of the
[other Dowker base questions](dowker-point-countable-bases.md).

The space could not be weakly Lindelöf. That would give it a
[countable base](../theorems/sigma-locally-countable-base-weakly-lindelof-imply-second-countable.md).
It would then be [metrizable](../theorems/regular-t2-second-countable-implies-metrizable.md),
hence [paracompact](../theorems/metrizable-implies-paracompact.md)
and [countably paracompact](../theorems/paracompact-implies-countably-paracompact.md).

---
name: Dowker spaces with point-countable bases
origin: literature
status: open
properties: [dowker, point-countable-base, sigma-point-finite-base, sigma-disjoint-base]
combinations:
  - [dowker, point-countable-base]
  - [dowker, sigma-point-finite-base]
  - [dowker, sigma-disjoint-base]
references:
  - source: nyikos-2020-classic-iii
    locator: '§5, Classic Problem XI and related problems A and B, pp. 9–10 of the author’s version'
    note: 'The principal question is stated for normal nonparacompact Hausdorff spaces. With a σ-disjoint base this is equivalent to asking for a Dowker space.'
  - source: handbook-set-theoretic-topology
    locator: 'Chapter 17, p. 752'
---
## Statement

Can a [Dowker space](../properties/dowker.md) have a
[point-countable base](../properties/point-countable-base.md)?
Can it have a [σ-point-finite base](../properties/sigma-point-finite-base.md)?
Can it even have a [σ-disjoint base](../properties/sigma-disjoint-base.md)?

## Restrictions

An affirmative answer to the last question would answer the first
two affirmatively. A σ-disjoint base is
[σ-point-finite](../theorems/sigma-disjoint-base-implies-sigma-point-finite-base.md),
and every σ-point-finite base is
[point-countable](../theorems/sigma-point-finite-base-implies-point-countable-base.md).

Any example would be
[first countable](../theorems/point-countable-base-implies-first-countable.md)
and [meta-Lindelöf](../theorems/point-countable-base-implies-meta-lindelof.md).
It could not be locally separable. Indeed, local separability would
give a [locally countable base](../theorems/point-countable-base-locally-separable-imply-locally-countable-base.md)
and hence a [σ-discrete base](../theorems/locally-countable-base-implies-sigma-discrete-base.md).
Since the space is normal Hausdorff, it would be
[metrizable](../theorems/bing-sigma-discrete-metrization.md),
hence [paracompact](../theorems/metrizable-implies-paracompact.md)
and [countably paracompact](../theorems/paracompact-implies-countably-paracompact.md).

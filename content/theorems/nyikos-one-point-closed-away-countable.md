---
name: Closed sets missing infinity in the compactification of Nyikos’s diamond Dowker space
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.countable_of_closed_away
concerns:
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
---
## Statement

Assume [diamond](../axioms/diamond.md). In the
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md),
every closed set missing the added point $\infty$ is countable.

## Proof

The compactification is [compact](one-point-compactification-compact.md).
A closed set missing $\infty$ is therefore a compact subset of the
original space. In particular it is countably compact, so it is
[countable](nyikos-countably-compact-subsets-countable.md). $\blacksquare$

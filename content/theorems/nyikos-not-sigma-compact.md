---
name: Nyikos’s diamond Dowker space is not σ-compact
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.not_sigmaCompact
concerns:
  spaces: [nyikos-diamond-dowker]
  properties: [sigma-compact]
---
## Statement

Assume [diamond](../axioms/diamond.md). Then
[Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md)
is not [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

Every compact subset is countably compact, hence
[countable](nyikos-countably-compact-subsets-countable.md). A countable
union of such sets is countable, whereas the space
[has cardinality $\aleph_1$](../spaces/nyikos-diamond-dowker/results/cardinality.md).
$\blacksquare$

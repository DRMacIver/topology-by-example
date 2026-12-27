---
name: The one-point compactification of Nyikos’s diamond Dowker space is completely normal
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.completelyNormal_onePoint
concerns:
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
  properties: [completely-normal]
---
## Statement

Assume [diamond](../axioms/diamond.md). The
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md)
is [completely normal](../properties/completely-normal.md).

## Proof

The original space is [completely normal](../spaces/nyikos-diamond-dowker/completely-normal.md),
[Hausdorff](../spaces/nyikos-diamond-dowker/t2.md) and
[weakly locally compact](../spaces/nyikos-diamond-dowker/weakly-locally-compact.md).
Under these hypotheses one-point compactification
[preserves complete normality](one-point-compactification-completely-normal-of-t2.md).
$\blacksquare$

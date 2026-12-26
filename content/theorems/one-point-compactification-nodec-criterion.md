---
name: 'Nowhere dense sets in a nodec one-point compactification'
kind: general
concerns:
  properties: [nodec]
status: lean
lean: TopologyByExample.NodecSpace.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [nodec](../properties/nodec.md) if and only if every nowhere
dense subset of $X$ is closed and finite.

## Proof

A nowhere dense subset of $X$ is also nowhere dense in $X^*$.
If $X^*$ is nodec, this subset is closed and
[discrete](nodec-iff-nowhere-dense-discrete.md). Being a closed subset
of a compact space, it is compact, hence finite.

Conversely, a nowhere dense subset of $X^*$ meets the open copy of $X$
in a nowhere dense subset of $X$. If this intersection is closed and
finite in $X$, it is compact and thus closed in $X^*$. Adjoining the
closed point at infinity if necessary preserves closedness. $\blacksquare$

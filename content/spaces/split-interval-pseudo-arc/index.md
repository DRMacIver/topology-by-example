---
name: Bouquet of pseudo-arcs over the split interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitIntervalPseudoArc.Space
  module: TopologyByExample.Spaces.SplitIntervalPseudoArc
forms:
  subject: the bouquet of pseudo-arcs over the split interval
---
## Definition

Let $D$ be the [split interval](../double-arrow/index.md) and let $P$ be the
[plane pseudo-arc](../pseudo-arc/index.md) containing $p=(0,0)$ and $r=(1,0)$.
In $D\times P$ identify all points of $D\times\{p\}$ to one point $v$ and
make no other identifications. Write $X$ for the resulting space with the
quotient topology and $q:D\times P\to X$ for the quotient map. The second
projection induces a continuous map $h:X\to P$. The complement of
$D\times\{p\}$ is open and is a union of entire equivalence classes, each a
singleton. Thus $q$ restricts to a homeomorphism from $D\times(P\setminus\{p\})$
onto $X\setminus\{v\}$.

## Description

The images $q(\{d\}\times P)$ meet at $v$, making the bouquet
[connected](connected.md), although [every path is constant](totally-path-disconnected.md).
The bouquet is [compact](compact.md) and [perfectly normal](perfectly-normal.md).
The copy of the split interval over $r$ prevents [metrizability](metrizable.md).

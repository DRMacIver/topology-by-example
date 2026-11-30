---
name: Locally compact
status: lean
lean: TopologyByExample.RationalSequence.instLocallyCompactSpace
order: 3
---
## Statement

Every neighbourhood of a point $x$ contains a compact neighbourhood of $x$.

## Proof

The sets $B(x, n)$, $n \in \mathbb{N}$, form a neighbourhood base at $x$ (see the
definition), and each of them is compact, since
[the basic neighbourhoods are compact](basic-neighbourhoods-compact.md).
$\blacksquare$

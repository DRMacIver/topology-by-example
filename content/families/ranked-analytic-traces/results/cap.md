---
name: 'A Bernstein colour in the branches'
order: 38
status: lean
lean: TopologyByExample.RankedTrace.sparse_card
---
## Statement

Fix a Bernstein subset $P$ of the ordinary line, so $P$ and
its complement meet every uncountable closed set. The set
$S=e^{-1}[P]$ has cardinality $\mathfrak c$.

## Proof

Use a [Bernstein partition](../../bernstein-colors/results/rigid-partition.md)
of the line. The set $K$ is an uncountable closed subset by the
[embedding](code.md), so $K\cap P$ has [size continuum](../../bernstein-colors/results/trace.md).
The map $e$ identifies $S$ with that intersection. $\blacksquare$

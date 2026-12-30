---
name: Every point of the real line has a dense orbit
status: lean
lean: TopologyByExample.LineBridges.Example.dense_orbit
---
## Statement

The orbit of each point on the original line is dense in the
whole space.

## Proof

The orbit of $x\in\mathbb R$ is
[$x+\sqrt2\mathbb Q$](group.md), dense in the line because
the rationals are dense and multiplication by $\sqrt2$ is a
homeomorphism. Every neighbourhood of a bridge contains
a nonempty open subset of the line. $\blacksquare$

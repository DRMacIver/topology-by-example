---
name: 'Ball traces in the fibres'
order: 3
status: lean
lean: TopologyByExample.VerticalBernstein.fibre_ball
---
## Statement

Each [fibre](fibres.md) is $\sigma$-connected, as is its intersection with
any nonempty open ball in $\mathbb C^2$.

## Proof

Use [$\sigma$-connectedness of Bernstein sets](../../bernstein-colors/values/sigma-connected.md)
in real dimension greater than one. For the second assertion, take a
radial homeomorphism from $\mathbb C^2$ onto the ball. Under it
the [preimage](../../bernstein-colors/results/preimage.md)
of the fibre is again Bernstein. Pull back a countable closed
partition along this map. $\blacksquare$

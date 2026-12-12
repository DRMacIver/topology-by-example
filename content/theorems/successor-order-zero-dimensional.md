---
name: Clopen bases for orders with successors
kind: general
concerns:
  properties: [linearly-orderable, zero-dimensional]
status: lean
lean: TopologyByExample.zeroDimensional_of_succOrder
---
## Statement

A linear order in which every nonmaximal element has an immediate
successor is [zero-dimensional](../properties/zero-dimensional.md)
in its [order topology](../properties/linearly-orderable.md).

## Proof

For each $x$ the closed initial segment ending at $x$ is open. It is
the open initial segment below the successor of $x$, or the whole
order if $x$ is greatest. Differences of such segments give clopen
intervals $(y,x]$, forming a neighbourhood base at every nonminimal
$x$. At a minimum the singleton itself is clopen. $\blacksquare$

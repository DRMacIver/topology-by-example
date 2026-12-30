---
name: 'A space with the topology induced by a map to a bisequential space is bisequential'
kind: general
concerns:
  properties: [strongly-frechet-urysohn, alpha-3]
status: lean
lean: TopologyByExample.BranchHedgehog.Bisequential.inducing
---
## Statement

If $X$ carries the topology induced by a map $f:X\to Y$ and
$Y$ is [bisequential](bisequential-strong-frechet.md), then
$X$ is bisequential.

## Proof

Map an ultrafilter converging to $x$ along $f$ to obtain an
ultrafilter converging to $f(x)$. Pull back a decreasing sequence
of members that eventually lies inside each neighbourhood of
$f(x)$. These inverse images belong to the original ultrafilter
and eventually lie in each neighbourhood of $x$ by the induced
topology. $\blacksquare$

In particular every subspace of a bisequential space is bisequential.

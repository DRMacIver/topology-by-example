---
name: Counting sequential topologies by convergent sequences
kind: general
concerns:
  properties: [sequential]
status: lean
lean: TopologyByExample.FrechetJoin.sequential_bound
---
## Statement

On an infinite set of cardinality $\kappa$ the number of
[sequential](../properties/sequential.md) topologies is at most
$2^{\kappa^{\aleph_0}}$.

## Proof

Record all pairs $(s,x)$ where $s$ is a sequence converging to $x$.
These determine the sequentially closed sets and hence the closed sets.
There are $\kappa^{\aleph_0}\cdot\kappa=\kappa^{\aleph_0}$ candidate
pairs, so their power set gives the bound. $\blacksquare$

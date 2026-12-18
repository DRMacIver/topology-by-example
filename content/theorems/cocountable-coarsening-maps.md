---
name: Maps into a cocountable coarsening from sequential spaces
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, sequential]
status: lean
lean: TopologyByExample.CocountableAt.continuous_iff
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md), and let $Y$ be
[sequential](../properties/sequential.md).
A map $Y\to X$ is continuous if and only if the same map into the
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ is continuous.

## Proof

*From $X$ to $\mathcal{C}(X)$.* The identity $X\to\mathcal{C}(X)$ is continuous.

*From $\mathcal{C}(X)$ to $X$.* By [agreement of sequential limits](cocountable-coarsening-sequences.md),
the map to $X$ takes each convergent sequence in $Y$ to a sequence
converging to the image of its limit. Sequentiality of $Y$ gives continuity. $\blacksquare$

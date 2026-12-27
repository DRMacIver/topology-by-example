---
name: Dendroids are weakly contractible
kind: general
concerns:
  properties: [arc-connected, metrizable, weakly-contractible]
status: lean
lean: TopologyByExample.Dendroids.weakContractible
---
## Statement

Every [dendroid](dendroid-endpoints-exist.md) is weakly contractible.

## Proof

Two complementary closed semicircles meet in two distinct points,
so hereditary unicoherence rules out a simple closed curve. The
space is nonempty, Hausdorff and path connected. Apply
[weak contractibility without circles](no-circle-weak-contraction.md).
$\blacksquare$

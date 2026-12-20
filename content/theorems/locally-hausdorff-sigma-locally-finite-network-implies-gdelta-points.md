---
name: Locally Hausdorff spaces with a σ-locally finite network have Gδ points
kind: implication
hypotheses: [locally-hausdorff, sigma-locally-finite-network]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.NetworkSeparation.point
---
## Statement

A [locally Hausdorff](../properties/locally-hausdorff.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix $x$ and an open Hausdorff neighbourhood $U$ of $x$. Each $y\in U$
distinct from $x$ has an open neighbourhood in $U$ disjoint from an
open neighbourhood of $x$ in $U$. Both neighbourhoods are open in the
whole space, so the closure of the former misses $x$. The
[local closure criterion](network-local-closure-gdelta.md) now applies
to $\{x\}$. $\blacksquare$

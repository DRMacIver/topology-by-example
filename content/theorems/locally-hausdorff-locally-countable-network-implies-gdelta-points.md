---
name: Locally Hausdorff spaces with a countable network near each point have Gδ points
kind: implication
hypotheses: [locally-hausdorff, locally-countable-network]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.LocallyCountableNetwork.gdeltaPoints
---
## Statement

A [locally Hausdorff](../properties/locally-hausdorff.md) space in which
each point has [a neighbourhood with a countable network](../properties/locally-countable-network.md)
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix $x$ and take an open Hausdorff neighbourhood $U$ of $x$ with a
countable network. We can do this by intersecting the interiors of
the two given neighbourhoods and restricting the network to that
intersection.

For each $y\in U\setminus\{x\}$ choose disjoint open sets $V_y,W_y$
in $U$ containing $y,x$ respectively. Since $U$ is
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md),
countably many $V_y$ cover $U\setminus\{x\}$. Intersecting $U$ with
the corresponding $W_y$ leaves just $x$. All these sets are open
in the whole space. $\blacksquare$

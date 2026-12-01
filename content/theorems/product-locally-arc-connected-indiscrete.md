---
name: Products with an indiscrete second factor preserve local arc connectedness under arc connectedness
kind: transfer
operator: product
clauses:
  - [~arg1.arc-connected, ~arg1.locally-arc-connected, ~arg2.indiscrete, result.locally-arc-connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_arcConnected_prod_indiscrete
lean_proof: "fun _ _ _ ↦ TopologyByExample.locallyArcConnectedSpace_arcConnected_prod_indiscrete"
---
## Statement

If $X$ is nontrivial, [arc connected](../properties/arc-connected.md) and
[locally arc connected](../properties/locally-arc-connected.md), and $Y$ is
[indiscrete](../properties/indiscrete.md), then $X\times Y$ is locally arc connected.

## Proof

Every nonempty open subset of $X$ has at least two points. Otherwise it is an
open singleton $\{x\}$. An injective path from $x$ to another point would have
$\{0\}$ as the inverse image of this open set, contradicting continuity.

Given a point of $X\times Y$ and an open neighbourhood, choose an open rectangle
inside it. In its first factor choose a smaller open arc-connected neighbourhood
$C$. This set is nontrivial by the preceding observation. The second factor $B$
is an indiscrete subspace of $Y$. Thus $C\times B$ is open and
[arc connected](product-arc-connected-indiscrete.md), as required. $\blacksquare$

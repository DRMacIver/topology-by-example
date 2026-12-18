---
name: Products with an indiscrete second factor preserve local injective path connectedness under T₁ connectedness
kind: transfer
operator: product
clauses:
  - [~arg1.t1, ~arg1.connected, ~arg1.locally-injectively-path-connected, ~arg2.indiscrete, result.locally-injectively-path-connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_t1_preconnected_prod_indiscrete
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_t1_preconnected_prod_indiscrete"
---
## Statement

If $X$ is nontrivial, [T₁](../properties/t1.md), [connected](../properties/connected.md) and [locally injectively path connected](../properties/locally-injectively-path-connected.md), and $Y$ is [indiscrete](../properties/indiscrete.md), then $X \times Y$ is locally injectively path connected.

## Proof

Because $X$ is T₁, connected and has at least two points, no nonempty open subset of $X$ can be a singleton, since a singleton is closed and could not be clopen without equalling $X$. Given $(x, y) \in U$ open in $X \times Y$, choose open neighbourhoods $A \ni x$ and $B \ni y$ with $A \times B \subseteq U$, and an open injectively path connected neighbourhood $C \subseteq A$ of $x$. Then $C$ has at least two points and $B$ is indiscrete, so $C \times B$ is an open [injectively path connected](product-injectively-path-connected-indiscrete.md) neighbourhood of $(x, y)$ contained in $U$. $\blacksquare$

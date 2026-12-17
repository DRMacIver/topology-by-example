---
name: Products with an indiscrete second factor preserve local injective path connectedness under injective path connectedness
kind: transfer
operator: product
clauses:
  - [~arg1.injectively-path-connected, ~arg1.locally-injectively-path-connected, ~arg2.indiscrete, result.locally-injectively-path-connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete
lean_proof: "fun _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete"
---
## Statement

If $X$ is nontrivial, [injectively path connected](../properties/injectively-path-connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md), and $Y$ is
[indiscrete](../properties/indiscrete.md), then $X\times Y$ is locally injectively path connected.

## Proof

We first show that every nonempty open subset of $X$ has at least two points.
Suppose for contradiction that $\{x\}$ is open in $X$. Because $X$ has at least
two points, there exists $x' \in X \setminus \{x\}$, and because $X$ is injectively
path connected there is an injective continuous path $\gamma : I \to X$ from $x$ to
$x'$. Then $\gamma^{-1}(\{x\}) = \{0\}$ would be open in $I$, a contradiction.

Now let $(x, y) \in U$ with $U \subseteq X \times Y$ open. Choose open
neighbourhoods $A \subseteq X$ of $x$ and $B \subseteq Y$ of $y$ such that
$A \times B \subseteq U$. Because $X$ is locally injectively path connected, there is an open
injectively path connected neighbourhood $C$ of $x$ with $C \subseteq A$. By the preceding
paragraph, $C$ has at least two points. Since $B$ is a subspace of the
indiscrete space $Y$, $B$ is indiscrete. By the
[product theorem for a nontrivial injectively path connected space and an indiscrete space](product-injectively-path-connected-indiscrete.md),
$C \times B$ is an open injectively path connected neighbourhood of $(x, y)$ contained in
$U$. Thus $X \times Y$ is locally injectively path connected. $\blacksquare$

---
name: Cozero complements in products with a strongly connected factor
kind: transfer
operator: product
clauses:
  - [~arg1.cozero-complemented, ~arg2.strongly-connected, result.cozero-complemented]
  - [~arg1.strongly-connected, ~arg2.cozero-complemented, result.cozero-complemented]
status: lean
lean: TopologyByExample.CozeroComplementedSpace.prod_stronglyConnected
lean_proof: >-
  ⟨TopologyByExample.CozeroComplementedSpace.prod_stronglyConnected,
  TopologyByExample.CozeroComplementedSpace.stronglyConnected_prod⟩
---
## Statement

The [product](../operators/product.md) of a
[cozero complemented](../properties/cozero-complemented.md) space and a
[strongly connected](../properties/strongly-connected.md) space, in either order,
is cozero complemented.

## Proof

Let $X$ be cozero complemented and $Y$ strongly connected. If $Y$ is empty,
the empty set is its own cozero complement in $X \times Y$. Otherwise fix
$b \in Y$. Given a continuous $f \colon X \times Y \to \mathbb{R}$, each map
$y \mapsto f(x,y)$ is constant. Thus the cozero set of $f$ is $U \times Y$,
where $U$ is the cozero set of $x \mapsto f(x,b)$.

Choose a cozero complement $V$ of $U$ in $X$. Pulling back along the first
projection shows that $V \times Y$ is a cozero set. It misses $U \times Y$,
and their union $(U \cup V) \times Y$ is dense since $U \cup V$ is dense in $X$.
The homeomorphism interchanging the factors gives the other order. $\blacksquare$

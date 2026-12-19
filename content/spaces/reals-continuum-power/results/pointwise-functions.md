---
name: Pointwise convergence on the discrete real line
status: lean
lean: TopologyByExample.RealsContinuumPower.cpDiscreteReals
order: 1
---
## Statement

Let $D$ be the [discrete real line](../../discrete-reals/index.md).
The [pointwise function space](../../../operators/pointwise-function-space.md)
$C_p(D,\mathbb R)$ is homeomorphic to $\mathbb R^{[0,1]}$.

## Proof

Every function on $D$ is continuous. The topology of pointwise convergence
is the product topology on $\mathbb R^D$. A bijection from $D$ to $[0,1]$
reindexes the factors, carrying each condition on finitely many coordinates
to the corresponding condition in $\mathbb R^{[0,1]}$. $\blacksquare$

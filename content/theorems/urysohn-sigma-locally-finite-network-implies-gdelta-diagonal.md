---
name: Urysohn spaces with a σ-locally finite network have a Gδ diagonal
kind: implication
hypotheses: [urysohn, sigma-locally-finite-network]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.NetworkSeparation.diagonal
---
## Statement

A [Urysohn](../properties/urysohn.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

The [square has a σ-locally finite network](product-sigma-locally-finite-network.md).
For $x\ne y$ choose neighbourhoods $A,B$ of $x,y$ with disjoint closures.
The closure of $A\times B$ is $\overline A\times\overline B$, which misses
the diagonal. Apply the [local closure criterion](network-local-closure-gdelta.md)
in the square. $\blacksquare$

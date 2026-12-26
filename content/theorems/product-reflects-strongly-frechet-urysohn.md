---
name: Strong Fréchet–Urysohn selection in product factors
kind: transfer
operator: product
clauses:
  - [~result.strongly-frechet-urysohn, arg1.strongly-frechet-urysohn]
exchange: true
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.factor
---
## Statement

If $Y$ is nonempty and the [product](../operators/product.md) $X\times Y$
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md), then $X$ is strongly Fréchet–Urysohn. The same holds with the factors exchanged.

## Proof

Fix $y\in Y$. The map $x\mapsto(x,y)$ embeds $X$ into $X\times Y$.
Apply [inheritance by subspaces](strong-frechet-induced.md). $\blacksquare$

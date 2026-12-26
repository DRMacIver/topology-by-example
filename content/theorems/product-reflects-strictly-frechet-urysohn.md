---
name: Strict Fréchet–Urysohn selection in product factors
kind: transfer
operator: product
clauses:
  - [~result.strictly-frechet-urysohn, arg1.strictly-frechet-urysohn]
exchange: true
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.factor
---
## Statement

If $Y$ is nonempty and the [product](../operators/product.md) $X\times Y$
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md), then $X$ is strictly Fréchet–Urysohn. The same holds with the factors exchanged.

## Proof

Fix $y\in Y$. The map $x\mapsto(x,y)$ embeds $X$ into $X\times Y$.
Apply [inheritance by subspaces](strict-frechet-induced.md). $\blacksquare$

---
name: A nontrivial arc connected space times an indiscrete space is arc connected
kind: transfer
operator: product
clauses:
  - [~arg1.arc-connected, ~arg2.indiscrete, result.arc-connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.arcConnectedSpace_prod_indiscrete
lean_proof: "fun _ _ ↦ TopologyByExample.arcConnectedSpace_prod_indiscrete"
---
## Statement

If $X$ is [arc connected](../properties/arc-connected.md) with at least two points
and $Y$ is [indiscrete](../properties/indiscrete.md), then $X\times Y$ is arc connected.

## Proof

Consider distinct endpoints $(x,i)$ and $(y,j)$. If $x\ne y$, take an injective
path from $x$ to $y$ in $X$ and any path from $i$ to $j$ in $Y$. The product path
is injective because its first coordinate is injective.

If $x=y$, then $i\ne j$. Choose $w\ne x$ and an injective path from $x$ to $w$.
Traverse it with second coordinate $i$, then traverse it backwards with second
coordinate $j$, assigning label $i$ only at the initial point of the return path.
Every map into $Y$ is continuous. The two paths meet only at their common endpoint,
so their concatenation is injective. $\blacksquare$

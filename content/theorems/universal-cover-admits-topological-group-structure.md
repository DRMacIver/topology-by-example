---
name: A topological group structure lifts to a simply connected cover
kind: general
status: lean
lean: TopologyByExample.admitsTopologicalGroupStructure_of_covering
concerns:
  properties: [simply-connected, locally-path-connected, admits-topological-group-structure]
---
## Statement

Let $p:X\to Y$ be a surjective covering map, with $X$
[simply connected](../properties/simply-connected.md) and
[locally path connected](../properties/locally-path-connected.md).
If $Y$ [admits a topological group structure](../properties/admits-topological-group-structure.md),
then so does $X$.

## Proof

Fix a topological group structure on $Y$ and choose $e\in p^{-1}(1)$.
The [product](product-simply-connected.md) $X\times X$ is simply connected,
and products of two locally path connected spaces are locally path connected.
Thus $(x,y)\mapsto p(x)p(y)$ lifts through $p$ to a continuous multiplication
$m$ on $X$ with $m(e,e)=e$. Likewise $x\mapsto p(x)^{-1}$ lifts to a
continuous map $i:X\to X$ with $i(e)=e$.

The maps $x\mapsto m(e,x)$ and $x\mapsto m(x,e)$ are lifts of $p$ agreeing
with the identity at $e$. By uniqueness they are the identity. The maps
$x\mapsto m(i(x),x)$ and $x\mapsto m(x,i(x))$ lift the constant map to $1$
and take $e$ to $e$, so both are constant at $e$. Finally
$$
m(m(x,y),z)\quad\text{and}\quad m(x,m(y,z))
$$
are lifts of $(x,y,z)\mapsto p(x)p(y)p(z)$ on the connected space $X^3$
and agree at $(e,e,e)$. They coincide, giving associativity. $\blacksquare$

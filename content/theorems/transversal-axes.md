---
name: 'Combining two local selection problems on the axes of a product'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.axes
---
## Statement

Consider the local requirements of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies.

Given points $x\in X$ and $y\in Y$, there is a space $Z$ with
a point $z$ at which each of these seven conditions holds exactly
when it holds at both $x$ and $y$.

## Proof

Take the subspace
$$
 Z=(X\times\{y\})\cup(\{x\}\times Y)
 \quad\text{of }X\times Y,
 \qquad z=(x,y).
$$
The maps $a\mapsto(a,y)$ and $b\mapsto(x,b)$ are embeddings with
images covering $Z$. Each map takes the distinguished point of
its domain to $z$, and the coordinate projections give the inverses
on the images. Since neighbourhoods in either axis are traces
of neighbourhoods in $Z$, a set in either domain converges to
the designated point exactly when its image converges to $z$.

The results for two covering injections now give the required
equivalences for the [five $\alpha$-properties](alpha-covering-injections.md),
the [full dichotomy](transversal-full-covering-injections.md)
and the [partial dichotomy](transversal-partial-covering-injections.md).
$\blacksquare$

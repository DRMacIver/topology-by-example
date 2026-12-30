---
name: 'Continuous maps to a $T_1$ space are constant on subspaces of products closed under finite changes if they are constant on the factors'
kind: general
concerns:
  properties: [strongly-connected, t1]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Changes.constant
---
## Statement

Let $T$ be a [$T_1$](../properties/t1.md) space. Suppose every
continuous map from any factor $Y_i$ to $T$ is constant. If a
subspace $S\subseteq\prod_i Y_i$ is closed under changes to finitely
many coordinates, every continuous map $S\to T$ is constant.

## Proof

Fix a continuous $f\colon S\to T$ and a point $x\in S$.
Each coordinate line through a point of $S$ lies in $S$,
and its parametrization by the corresponding factor is continuous.
Thus $f$ is constant along each line. It takes the value $f(x)$
on all finite changes of $x$.

Those changes meet every basic open neighbourhood of any point of
$S$, since such a neighbourhood restricts only finitely many coordinates.
The fibre over $f(x)$ is closed, hence all of $S$. $\blacksquare$

Taking $T=\mathbb R$ shows that $S$ is
[strongly connected](../properties/strongly-connected.md) if every
factor is.

---
name: Extending maps to a finite bouquet of circles
kind: general
concerns: {properties: [normal, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.GraphRecognition.finite_bouquet_extension
---
## Statement

Let $K$ be [normal](../properties/normal.md) and of
[covering dimension at most one](../properties/dim-at-most-one.md).
Every continuous map from a closed subspace of $K$ into a bouquet
of finitely many [circles](../spaces/circle/index.md) extends
continuously over $K$.

## Proof

Realise the bouquet of $n$ circles as the subspace of $(S^1)^n$
where at most one coordinate differs from $1$. Indeed, place each
circle along its own coordinate with all the others fixed at $1$.
This gives a continuous bijection from the bouquet onto the indicated
subspace, hence a homeomorphism by compactness. For $n=0$ the bouquet
is a point.

Let $A$ be the closed subspace and write $f_i$ for the coordinates
of the given map. By the [circle extension theorem](circle-extension-dimension-one.md)
choose continuous $p_i:K\to S^1$ extending $f_i$. Put
$$
U_i=\{x\in K:\lvert p_i(x)-1\rvert>\lvert p_j(x)-1\rvert
\text{ for all }j\ne i\}.
$$
These sets are open by finiteness and pairwise disjoint. If $x\in A$
and $f_i(x)\ne 1$, every other coordinate is $1$, so $x\in U_i$.

On the closed set $A\cup(K\setminus U_i)$ prescribe $f_i$ on $A$
and $1$ on $K\setminus U_i$. These agree on the intersection and
therefore define a continuous map. Apply the circle extension theorem
again to obtain $q_i:K\to S^1$ with these values. The sets $U_i$ are
disjoint, so at each point at most one $q_i$ differs from $1$.
Thus the tuple of the $q_i$ gives the required extension into the
bouquet. $\blacksquare$

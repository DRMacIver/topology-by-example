---
name: Cone blow-up of a Baire Lipham space
arity: 1
lean: TopologyByExample.LiphamCategoryCones.Space true {arg1}
notation: 'C_B({arg1})'
phrase: the cone blow-up of a Baire Lipham space with fibre {arg1}
---
## Definition

Choose a nondegenerate separable metric [biconnected](../properties/biconnected.md)
space $M$ with the following properties.

- $M$ is [Baire](../properties/baire.md).
- The complement of every finite set in $M$ is connected.
- Some countable $K\subseteq M$ meets the intersection of every two nondegenerate
  connected subsets of $M$.

Fix $p\in M\setminus K$. Such a point exists since the distance from a fixed
point of $M$ takes all values in a nondegenerate interval.

Let $X$ have a dense sequence $(x_n)$. Use the [uniform-height cone](uniform-cone.md)
$C_u(X)$ with apex $v$. Define a curve $\gamma:(0,\infty)\to C_u(X)$ as follows.
On each interval $[1/(k+2),1/(k+1)]$ the curve runs up the ray at $x_{n_k}$
from $v$ to height one and back to $v$, linearly in height on each half.
Here $(n_k)$ visits every natural number infinitely often. Set $\gamma(t)=v$
for $t>1$. The **cone blow-up** with fibre $X$ is the following subspace of
$M\times C_u(X)$.
$$
\{(y,\gamma(d(y,p))):y\ne p\}\ \cup\
\{(p,(x,1)):x\in X\}.
$$

If no such $M$ exists or $X$ has no dense sequence, take $X$ itself.

## Notes

Under [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md)
the [Polish biconnected space](../spaces/polish-biconnected-vl/index.md)
supplies such an $M$. See the [properties of the blow-up](../theorems/baire-lipham-cone-properties.md)
and the [non-Baire variant](nonbaire-lipham-cone.md).

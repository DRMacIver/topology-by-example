---
name: A compact subspace mapping onto $\beta\mathbb N$ from a cozero set
kind: general
concerns:
  properties: [f-space, compact, contains-beta-nat]
status: lean
lean: TopologyByExample.FSpace.surjection_of_test
---
## Statement

Let $g$ be a continuous map from a [compact](../properties/compact.md)
space $K$ into an [F-space](../properties/f-space.md) $X$. If some
cozero set has nonclosed inverse image under $g$, then a compact subspace
of $X$ maps continuously onto
[$\beta\mathbb N$](../spaces/stone-cech-naturals/index.md).

## Proof

Write the cozero set as $\{f>0\}$ with $f$ continuous and nonnegative.
At some point of the closure of its inverse image, $f\circ g$ vanishes.
Hence $f\circ g$ takes arbitrarily small positive values. Choose
$u_n\in K$ so that $f(g(u_n))$ decreases strictly, with the values
lying in pairwise disjoint open intervals $I_n$.

Put $v_n=g(u_n)$. For $A\subseteq\mathbb N$, the terms indexed by $A$
and by its complement lie in disjoint cozero sets, the inverse images
under $f$ of the corresponding unions of intervals. Their closures
are therefore disjoint.

For each $y\in\overline{v[\mathbb N]}$, the inverse images under $v$
of neighbourhoods of $y$ have the finite intersection property.
Extend them to an ultrafilter $q(y)$ on $\mathbb N$. The separation
just proved gives
$$A\in q(y)\quad\Longleftrightarrow\quad
y\notin\overline{v[\mathbb N\setminus A]}.$$
Thus $q(y)$ is unique, and $q$ is continuous since the sets of
ultrafilters containing a given $A$ form a base for $\beta\mathbb N$.

Restrict $q$ to the compact subspace
$g[K]\cap\overline{v[\mathbb N]}$. For every ultrafilter $p$ on
$\mathbb N$, compactness gives a limit $z$ of $u$ along $p$. Then
$v$ tends to $g(z)$ along $p$, so $q(g(z))=p$. $\blacksquare$

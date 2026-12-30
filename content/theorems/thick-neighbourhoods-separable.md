---
name: 'Hereditary separability with thick neighbourhoods'
kind: general
concerns:
  properties: [hereditarily-separable, separable]
  operators: [product]
status: lean
lean: TopologyByExample.DensityPowers.separable_power
---
## Statement

Let $e:X\to\mathbb R$ be an injection satisfying the
[neighbourhood condition](thick-neighbourhoods-lift.md).
Assume that for each null set $N\subseteq\mathbb R^m$ in any
positive finite dimension, every tuple of distinct points of
$e(X)$ avoids $N$ once a countable set of coordinate values
depending on $N$ has been excluded.

Then every finite power of $X$ is
[hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Induct on $m$, starting with the one-point space $X^0$. Let
$T\subseteq X^m$. By second countability of the ordinary topology on
$\mathbb R^m$, choose a countable $D\subseteq T$ with $e^m(D)$
dense in $e^m(T)$. Put $F=\overline{e^m(D)}$ in $\mathbb R^m$.

Take $t\in T$ with $e^m(t)$ a density point of $F$. For any open
neighbourhood $U$ of $t$, apply the neighbourhood condition to a
rectangle about $t$ inside $U$. This gives ordinary open $V_i$
with $V_i\in p_{e(t_i)}$ and $(e^m)^{-1}(\prod_i V_i)\subseteq U$.
The [common choice of radii](measure-traces-density.md) gives a
positive lower bound on the fraction of a cube about $e^m(t)$
occupied by $\prod_i V_i$ for ultrafilter-almost all radii.
Since $F$ has density one there, the open box meets $F$ and hence
$e^m(D)$. Thus $t\in\overline D$.

The remaining tuples project into the set of points of $F$ at which
$F$ fails to have density one. This set is null by the Lebesgue
density theorem. The remaining tuples therefore lie in countably
many slices $t_i=c$ and diagonals $t_i=t_j$ for $i\ne j$. Each is
homeomorphic to the preceding power by deleting one coordinate.
For each, add to $D$ a countable dense subset of its intersection
with $T$, using induction. The enlarged set is countable and dense
in $T$. $\blacksquare$

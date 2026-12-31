---
name: 'Cantor cubes in dyadic compacta at regular cardinals'
kind: general
concerns:
  properties: [dyadic]
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_cube_of_regular
---
## Statement

Let $\kappa$ be a regular uncountable cardinal. Every
[dyadic](../properties/dyadic.md) space $X$ of weight at least
$\kappa$ contains a copy of the Cantor cube $2^\kappa$.

## Proof

Fix a continuous surjection $f:2^I\to X$. Call a coordinate $i$
*essential* if there are two inputs that differ only at $i$ and have
different images. Write $E$ for the set of essential coordinates.

*Bounding the weight.* Suppose $x,y$ agree on $E$. Changing finitely
many coordinates outside $E$ leaves $f(y)$ fixed. Such changes to
$y$ can match $x$ on any prescribed finite set of coordinates, so
$x$ belongs to the closed fibre of $f(y)$. Setting every coordinate
outside $E$ to zero therefore gives a continuous surjection
$g:2^E\to X$.

The finite unions $U$ of basic cylinders in $2^E$ give a base
$$
\{X\setminus g[2^E\setminus U]: U\text{ as above}\}
$$
of size at most $\max\{\aleph_0,|E|\}$. Indeed, the sets are open by
compactness and Hausdorffness. For $p\in V$ with $V$ open, cover
$g^{-1}\{p\}$ by finitely many cylinders contained in $g^{-1}V$.
Their union gives a base element between $p$ and $V$. Thus
$|E|\ge\kappa$.

*Making independent choices.* For each $i\in E$ choose witnesses
$x_i^0,x_i^1$. Separate their images by disjoint open sets and take
basic cylinders about the witnesses mapping into these sets. We can
use the same finite support $F_i$ for both cylinders by taking the
union of their supports. Apply the
[$\Delta$-system lemma](finite-delta-system.md) to retain at least
$\kappa$ indices whose supports meet pairwise in a fixed finite set
$R$. Discard the finitely many indices in $R$. The two witnesses for
each remaining index agree on $R$. Since there are only finitely many
possible restrictions to $R$, retain a set $J$ of $\kappa$ indices
where even these restrictions agree across all the pairs.

For $t\in 2^J$, define $z(t)$ to agree on $F_i$ with $x_i^{t(i)}$
for each $i\in J$ and to be zero elsewhere. The prescriptions agree
on every overlap. Each coordinate is constant or depends on a single
bit of $t$, so $t\mapsto z(t)$ is continuous. If $t$ and $t'$ differ
at $i$, the two values $f(z(t))$ and $f(z(t'))$ lie in disjoint open
sets. This gives a continuous injection of the compact cube into the
Hausdorff space $X$, hence an embedding. $\blacksquare$

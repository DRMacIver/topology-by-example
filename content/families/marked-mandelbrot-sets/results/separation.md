---
name: 'A uniform Hausdorff gap from the Julia family'
status: lean
lean: TopologyByExample.exists_pos_le_dist_quadratic_families
order: 20
---
## Statement

There exists $\delta>0$ such that $d_H(A,B)\ge\delta$ whenever $A,B$
are compact plane sets satisfying
$$
 J_c\subseteq A\subseteq K_c,\qquad \partial M_z\subseteq B\subseteq M_z
$$
for any $c,z\in\mathbb C$.

## Proof

The two families are closed by the recovery results for
[Julia parameters](../../quadratic-julia-sets/results/recovery.md) and
[marks](recovery.md). They are disjoint. Otherwise $J_c\subseteq M_z$
and [polynomial rigidity](../../../theorems/polynomial-locus-rigidity.md)
would identify the parameters of the polynomial recursions defining
$K_c$ and $M_z$. These are the constant $c$ and the variable $t$,
with initial monic linear polynomials $t$ and $t+z^2$ respectively.

To get a *uniform* bound, consider $d_H(A,B)<1$. The Julia set contains
some opposite pair $w,-w$ since the filled set is invariant under
negation. For $b\in M_z$, we have
$|b+z^2|\le\max(4,2|z|)$ by the [orbit bounds](levels.md).
Indeed $z^2+b$ has a bounded orbit for parameter $b$, and
$|b|\le\max(8,2|z|^2)$. If $|z^2+b|> \max(4,2|z|)$,
squaring and adding $b$ more than doubles its modulus, and the
same holds at each subsequent step. Both $w$ and $-w$ are within
one of points in $B$, so
$$
 |z|^2\le\frac{|w+z^2|+|-w+z^2|}{2}<1+\max(4,2|z|).
$$
Hence $|z|<3$ and $B$ lies in the closed disc of radius $18$.

The nonempty compact subsets of this disc form a compact hyperspace.
The part of the second family in it is compact and disjoint from the
closed first family, giving a positive lower bound there. Taking the
minimum with one gives a bound everywhere. $\blacksquare$

---
name: Caliber of the pointwise function space and the small diagonal
kind: general
concerns:
  properties: [small-diagonal, compact, t2]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.caliber_iff_smallDiagonal
references:
- source: tkachuk-small-diagonal-2019
  locator: Abstract
  note: 'Proved there for Lindelöf spaces and every regular uncountable cardinal. This is the compact case at $\aleph_1$.'
---
## Statement

For a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space $X$, the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,\mathbb R)$ has caliber $\aleph_1$ if and only if $X$ has a
[small diagonal](../properties/small-diagonal.md). Caliber $\aleph_1$
means that every uncountable indexed family of nonempty open sets has
an uncountable subfamily with nonempty intersection.

## Proof

Suppose first that the function space has caliber $\aleph_1$.
For an uncountable set of pairs $(x,y)$ with $x\ne y$, take the open
sets
$$
\{f:f(x)+\tfrac12<f(y)\}.
$$
Each is nonempty by Urysohn's lemma. Some $f$ belongs to uncountably
many of them. The corresponding pairs lie in the closed set
$\{(x,y):f(x)+\tfrac12\le f(y)\}$, which misses the diagonal.

Conversely assume $X$ has a small diagonal. An uncountable indexed
family of pairs $(x_i,y_i)$ with $x_i\ne y_i$ has an uncountable
subfamily for which the sets of first and second coordinates have
disjoint closures. Indeed, if one pair occurs uncountably often we
can use it. Otherwise there are uncountably many distinct pairs.
Take an uncountable subset whose closure misses the diagonal. That
closure is compact, so finitely many open rectangles with disjoint
closures of their two factors cover it. One rectangle contains
uncountably many of the pairs.

Now let $U_i$ be an uncountable family of nonempty open sets in
$C_p(X,\mathbb R)$. For each $i$ choose a basic open set inside
$U_i$ and prescribe a rational value in each of its finitely many
evaluation intervals. There are only countably many finite lists of
rationals, so on an uncountable set of indices the same list
$q_1,\ldots,q_n$ works at distinct points $x_{i1},\ldots,x_{in}$.

Apply the preceding observation successively to the pairs
$(x_{ij},x_{ik})$ for each $j<k$. We retain an uncountable set $J$
of indices such that the closed sets
$F_j=\overline{\{x_{ij}:i\in J\}}$ are pairwise disjoint.
By Urysohn's lemma choose a continuous $u_j$ equal to one on $F_j$
and zero on the union of the other $F_k$. Then $\sum_j q_j u_j$
belongs to every $U_i$ for $i\in J$. $\blacksquare$

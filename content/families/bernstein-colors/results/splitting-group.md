---
name: 'Bernstein subgroups splitting closed relations'
order: 21
status: lean
lean: TopologyByExample.BernsteinGroup.exists_unmatched
---
## Statement

Every countable subset $B$ of a nontrivial separable real Banach space
$V$ lies in a Bernstein additive subgroup $H$ of $V$ closed under
rational dilations. One can require $H$ to split all
[eligible closed relations](../index.md) and to fail
[countable dense homogeneity](../../../properties/countable-dense-homogeneous.md).

## Proof

We construct the subgroup as a rational span, keeping the second
coordinate of each selected pair outside that span.

*Choosing the pairs.* List the eligible closed relations $R_i$ in $V^2$,
with repetitions, over the initial ordinal of $\mathfrak c$.
There are at most $\mathfrak c$ closed sets by second countability,
and $V^2$ itself [qualifies](squares.md), since $V$ contains a real line
and has size at most $\mathfrak c$ by second countability and Hausdorffness.

At stage $i$ let $A_i$ be the rational span of $B$ and both coordinates
of all earlier pairs. This has size less than $\mathfrak c$, since its
elements are finite sums with rational coefficients from one fixed set
of fewer than $\mathfrak c$ generators. Choose $(x_i,y_i)\in R_i$ with
$x_i\notin A_i$ and $y_i-qx_i\notin A_i$ for every rational $q$.

*Keeping the second coordinates out.* Let $H$ be the rational span of $B$
and all $x_i$. If $y_i$ belonged to $H$, write it as a finite linear
combination of these generators. If some $x_j$ with $j>i$ occurred
with nonzero coefficient, take the greatest such $j$ and solve for $x_j$.
This would put $x_j$ in $A_j$. Otherwise $y_i-qx_i\in A_i$ for some
rational $q$, again impossible.

*The resulting subgroup.* Each pair splits its relation. Every uncountable
closed $F\subseteq V$ has size $\mathfrak c$ by the
[Cantor square theorem](two-cantor.md) and second countability.
Thus its [square is eligible](squares.md), and splitting that square
makes both $H$ and its complement meet $F$. This proves the Bernstein
property. Splitting also [precludes countable dense homogeneity](../values/not-cdh.md). $\blacksquare$

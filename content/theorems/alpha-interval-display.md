---
name: 'Using a cofinite scale to prescribe all three row ideals'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.CofiniteScale.display
---
## Statement

Let $B\subseteq H\subseteq T$ be [ideals](transversal-single-ideal.md)
on $\mathbb N$, allowing the full ideal. Suppose that

* $B$ is [closed below $\mathfrak b$](alpha-row-closure.md),
* $B$ and $H$ have [meagre restrictions](alpha-interval-restrictions.md),
* $X$ is a [cofinite scale](alpha-interval-positive.md) with $|B|\le |X|$.

Then the unique nonisolated point of some countable Hausdorff
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space
[displays $(B,H,T)$](alpha-triple-tests.md) on a single disjoint array.

## Proof

Assign distinct functions $g_E\in X$ to the sets $E\in B$. For
$f:\mathbb N\to\mathbb N$ put
$$
 \mathcal V_f=\bigl\{\{n\in E\mid g_E(n)<f(n)\}\mid E\in B\bigr\}.
$$
We first find infinite sets in the
[orthogonal](transversal-single-ideal.md) of $\mathcal V_f$
that avoid specified initial segments. This will give the triple
$(B,H,H)$, after which we enlarge the last ideal.

*Avoiding initial segments.* Fix $I=B$ or $I=H$, a set $D\notin I$
and any sequence $c_n\subseteq\mathbb N$.
By [domination on a positive subset](alpha-interval-positive.md)
there are $W\subseteq D$ outside $I$ and a family
$\mathcal K\subseteq B$ of size less than $\mathfrak b$ such
that for $E\in B\setminus\mathcal K$ the set
$\{n\in W\mid g_E(n)<f(n)\}$ is finite. Indeed, take for
$\mathcal K$ the inverse image of the exceptional family under
the injection $E\mapsto g_E$.

By closure, $\mathcal K^{\perp\perp}\subseteq B\subseteq I$.
Apply [avoidance for small families](alpha-row-branches.md)
to $\mathcal K,I,W$ and the $c_n$. Write $Q\restriction n$
for the elements of $Q$ below $n$. We get an infinite
$Z\subseteq W$ in $\mathcal K^\perp$ such that for every $Q\in I$
$$
 \{n\in Z\cap Q\mid c_n\restriction n=Q\restriction n\}
 \text{ is finite}.
$$
In fact $Z\in\mathcal V_f^\perp$. For $E\in\mathcal K$ its
intersection with $E$ is already finite, and for the other $E$
the bound on $W$ suffices.

*Presenting the first two ideals.* Use
[choices avoiding partial graphs](alpha-row-choices.md).
As in the [partial graph construction](alpha-triple-graphs.md),
number the positions in each row $n$ by $\mathbb N$. Leave
infinitely many blank and assign infinitely many positions to
each label $L\subseteq [0,n)$. For $Q\in H$ let $M_Q$ take all
positions labelled $Q\restriction n$ on $n\in Q$ and none elsewhere.
For every $f$, forbid its graph on each $Z\in\mathcal V_f^\perp$
for which this graph meets every $M_Q$ finitely.

Each $M_Q$ avoids the forbidden graphs and gives infinite
sections on $Q$. For $E\in B$ take precisely the positions above
$g_E(n)$ on rows $n\in E$ and nothing elsewhere. A forbidden
graph on $Z$ can meet these tails only on
$Z\cap\{n\in E\mid g_E(n)<f(n)\}$, which is finite.

*Excluding other choices.* If avoiding choices are cofinite on
$D\notin B$, select a chosen blank $f(n)$ on each row in $D$,
extending $f$ arbitrarily elsewhere. Apply the first step with
$I=B$ and all $c_n$ empty. The graph on the resulting $Z$ misses
every $M_Q$, so it is a forbidden infinite subset of the choices.

If avoiding choices meet all rows in $D\notin H$, pick one such
position $f(n)$ per required row, again extending arbitrarily.
Let $c_n$ be its label, using the empty set for a blank. Apply
the first step with $I=H$. On $Z$ the graph meets each $M_Q$
finitely by the initial segment condition. This again gives a
forbidden infinite subset. Thus the infinite and nonempty
section ideals both equal $H$.

Finally [enlarge the hit ideal](alpha-row-enlargement.md)
from $H$ to $T$. The [choice criterion](alpha-row-choices.md)
gives a space with all the stated properties. $\blacksquare$

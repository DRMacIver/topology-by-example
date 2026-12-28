---
name: 'Strong Choquet after deleting sets with closed covers'
kind: general
concerns:
  properties: [strongly-choquet, completely-metrizable]
status: lean
lean: TopologyByExample.DeletionChoquet.strongly_choquet
---
## Statement

Let $X$ be [completely metrizable](../properties/completely-metrizable.md)
and let $\mathcal J$ be an ideal of subsets of $X$. Suppose each
$E\in\mathcal J$ is covered by countably many closed members of
$\mathcal J$. The topology with base
$$
 \{B\setminus E:B\text{ open in }X,\ E\in\mathcal J\}
$$
is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

Fix a compatible complete metric on $X$. We use the game with
arbitrary neighbourhoods. All distances and closures below refer
to the original metric.

*The strategy.* At turn $n$ the first player marks $x_n$ in
a neighbourhood $U_n$ for the refinement. Choose an ordinary
open set $B_n$ and a deletion $E_n\in\mathcal J$ with
$x_n\in B_n\setminus E_n\subseteq U_n$.
Cover $E_n$ by closed sets $F_{nm}\in\mathcal J$ for $m\in\mathbb N$.
Fix these choices as functions of the marked neighbourhood.

Start the reply $V_n$ by intersecting $U_n$ with a closed
neighbourhood of $x_n$ inside $B_n$ and with the ball of radius
$1/(n+1)$ about $x_n$. For each $i,m<n$ impose one more restriction.

* If $x_n\notin F_{im}$, intersect with a closed neighbourhood
  of $x_n$ missing $F_{im}$.
* If $x_n\in F_{im}$, delete $F_{im}\setminus\{x_n\}$.

These are finitely many neighbourhood restrictions in the refinement.
Indeed each deletion in the second case belongs to $\mathcal J$
by heredity. This gives a legal reply determined by the history.

*The limit.* The replies are nested, so $x_k\in V_n$ whenever
$k\ge n$. The ball bounds make the marks Cauchy. Their limit $y$
belongs to $\overline{V_n}\subseteq B_n$ for each $n$.

Suppose $y\notin U_i$. Then $y\in E_i$, so $y\in F_{im}$ for
some $m$. For every $n>\max(i,m)$ the mark $x_n$ must belong
to $F_{im}$, since otherwise $\overline{V_n}$ would miss $F_{im}$.
At the first of these turns, the only point of $F_{im}$ retained
in the reply is its mark. All later marks equal it. Hence $y$
is this mark, which belongs to $U_i$ by nesting, a contradiction.
Thus $y\in\bigcap_i U_i$. $\blacksquare$

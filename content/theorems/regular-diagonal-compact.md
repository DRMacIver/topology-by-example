---
name: 'McArthur’s theorem on regular $G_\delta$-diagonals'
kind: general
concerns:
  properties: [regular, compact, metrizable, gdelta-diagonal, pseudocompact]
status: lean
lean: TopologyByExample.RegularDiagonals.Tests.compact_metrizable
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, paragraph after Example 2.5, author copy p. 5'
    note: 'Attribution and statement of McArthur’s theorem.'
---
## Statement

Let $X$ be [regular](../properties/regular.md) and feebly compact,
meaning that for any sequence of nonempty open sets there is a
point each of whose neighbourhoods meets infinitely many terms.
This last condition holds, in particular, for
[completely regular](../properties/completely-regular.md)
[pseudocompact](../properties/pseudocompact.md) spaces by the
[locally finite open family criterion](pseudocompact-locally-finite-open.md).

Suppose $X$ has a *regular $G_\delta$-diagonal*. This means
there are open sets $W_n\subseteq X^2$ with
$$
 \Delta_X\subseteq W_n,\qquad
 \bigcap_n\overline{W_n}=\Delta_X.
$$
Then $X$ is [compact](../properties/compact.md)
and [metrizable](../properties/metrizable.md).

## Proof

The diagonal is closed, so $X$ is Hausdorff.
By finite intersections make the $W_n$ decreasing.
Write $W_n(x)=\{y:(x,y)\in W_n\}$.

*Moving sections.* If $y_n\to x$ and $V_n$ is a nonempty
open subset of $W_n(y_n)$, let $z$ be a cluster point of the
sequence of sets $V_n$ given by feeble compactness.
Each product neighbourhood of $(x,z)$ meets every $W_j$.
Indeed choose $n\ge j$ with $y_n$ in its first factor and $V_n$
meeting its second. Hence $z=x$.

*Shrinking sections.* For any neighbourhood $U$ of $x$
choose a closed neighbourhood $K\subseteq U$ of $x$.
If no $W_n(x)$ lies in $U$, use $y_n=x$ and
$V_n=W_n(x)\setminus K$ in the preceding argument.
The conclusion that $x$ is a cluster point is impossible.
Thus the sections $W_n(x)$ form a neighbourhood base.

*Accumulation.* In an infinite set choose distinct $x_m$
and open $U_m\ni x_m$ with $U_m^2\subseteq W_m$.
Take a cluster point $x$ of the $U_m$.
If $x$ fails to accumulate the given set, a closed neighbourhood
$K$ of $x$ misses all $x_m$ with $m$ sufficiently large.
For each $n$ take such an $m\ge n$ with
$y_n\in W_n(x)\cap U_m$. Then $y_n\to x$, and
$W_n(y_n)\setminus K$ contains $x_m$.
The moving sections argument gives the same contradiction.

Thus $X$ is [countably compact](t1-limit-point-compact-implies-countably-compact.md).
Its diagonal is a $G_\delta$ since $\Delta_X=\bigcap_n W_n$.
The [countably compact diagonal theorem](countably-compact-gdelta-diagonal-implies-compact.md)
gives compactness, then [Šneider’s theorem](sneider-compact-t2-gdelta-diagonal-metrizable.md)
gives metrizability. $\blacksquare$

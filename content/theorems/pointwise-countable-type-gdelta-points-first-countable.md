---
name: Countable character at $G_\delta$ points of spaces of pointwise countable type
kind: implication
hypotheses: [t2, pointwise-countable-type, gdelta-points]
conclusion: first-countable
status: lean
lean: TopologyByExample.PointwiseCountableType.firstCountable
---
## Statement

Every [Hausdorff](../properties/t2.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
with [$G_\delta$ points](../properties/gdelta-points.md)
is [first countable](../properties/first-countable.md).

## Proof

At a point $x$, take a compact set $K$ through $x$ with countable outer
base $\mathcal B$ and write $\{x\}=\bigcap_n G_n$ with each $G_n$ open.
Separating $x$ from the compact set $K\setminus G_n$ gives an open
neighbourhood $V_n$ of $x$ with $K\cap\overline{V_n}\subseteq G_n$.

Finite intersections from $\mathcal B\cup\{V_n:n\in\mathbb N\}$ form a
countable local base at $x$. Otherwise, for some open neighbourhood $U$
of $x$ all those intersections meet $X\setminus U$. An ultrafilter
containing the family and $X\setminus U$ converges to some $y\in K$.
Indeed, it contains every neighbourhood of $K$, so neighbourhoods of
points in $K$ omitted by the ultrafilter cannot cover $K$, by compactness.
Then $y$ belongs to every $\overline{V_n}$ and hence to every $G_n$.
Thus $y=x$, contrary to the presence of $X\setminus U$ in the ultrafilter. $\blacksquare$

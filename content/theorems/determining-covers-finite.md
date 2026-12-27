---
name: 'Finite local covers in $A$-spaces'
kind: general
concerns: {properties: [regular, gdelta-points, first-countable]}
status: lean
lean: TopologyByExample.DeterminingCover.Cover.local_of_a
references:
  - source: gruenhage-michael-tanaka-determining-covers
    locator: 'Lemma 2.6(b), p. 307'
    note: 'The finite local conclusion for first countable spaces. Here closed selections replace the choice of a convergent sequence.'
---
## Statement

Call $X$ an **$A$-space** if the following holds. For any $x\in X$
and decreasing sequence $(A_n)$ with
$x\in\overline{A_n\setminus\{x\}}$ for each $n$, one can choose sets
$B_n\subseteq A_n$, closed in $X$, whose union is not closed in $X$.

Let $X$ be a [regular](../properties/regular.md) $A$-space with a
[point-countable determining cover](determining-covers-points.md)
by subspaces with [$G_\delta$ points](../properties/gdelta-points.md).
At each $x\in X$, finitely many cover members containing $x$ have
union containing a neighbourhood of $x$.

## Proof

Fix $x$. By the [point theorem](determining-covers-points.md),
$\{x\}$ is a $G_\delta$ in $X$. Shrink the open sets to closed
neighbourhoods of $x$ and take successive finite intersections.
This gives decreasing closed neighbourhoods $V_n$ with intersection
$\{x\}$.

List the members through $x$ as $P_0,P_1,\ldots$, repeating members
if necessary. Suppose no finite union of them is a neighbourhood of
$x$. Then $x$ lies in the closure of each set
$$
  A_n=V_n\setminus\bigcup_{i\le n}P_i.
$$
These sets decrease and all omit $x$. Choose closed $B_n\subseteq A_n$
with nonclosed union $B$.

Only $x$ can be a missing limit point of $B$. For $y\ne x$ choose
$n$ with $y\notin V_n$. Off $V_n$, the set $B$ agrees with the
finite union $\bigcup_{i<n}B_i$. Thus on each cover member missing
$x$ the trace of $B$ is closed. On $P_i$ it is also closed, since
there only $B_0,\ldots,B_{i-1}$ contribute. Determination gives
that $B$ is closed, a contradiction. $\blacksquare$

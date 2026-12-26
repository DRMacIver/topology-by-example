---
name: Decreasing closed sets and their limiting contact set
kind: general
concerns:
  properties: [dim-at-most-one, t1, totally-disconnected, compact, second-countable, t2]
status: lean
lean: TopologyByExample.MonotoneLight.totallyDisconnected_iInter_contact
---
## Statement

Suppose $f\colon Y\to X$ is continuous with
[totally disconnected](../properties/totally-disconnected.md) fibres.
Assume $Y$ is compact, second countable and Hausdorff, while $X$ is
$T_1$ and [$\dim X\le 1$](../properties/dim-at-most-one.md).
Let $B_n$ be decreasing closed subsets of $X$ with empty intersection.
Then the intersection of the [contact sets](light-contact-density.md)
$P(B_n)$ is totally disconnected.

## Proof

Suppose this intersection contains a connected set with two distinct
points. Its closure $C$ in $Y$ is still connected, is compact and lies in
every $P(B_n)$. For every nonempty relatively open $O\subseteq C$,
$$
B_n\cap\overline{f(O)}\ne\varnothing.
$$
Otherwise the complement of $\overline{f(O)}$ would be an open
neighbourhood of $B_n$ whose inverse image misses $O$, contradicting
[density on $C$](light-contact-density.md). In fact the displayed
intersection is infinite, since any finite set eventually misses $B_n$.

Let $\mathcal B$ be a countable base of nonempty open sets of $C$.
List $\{1,2,3\}\times\mathcal B$ as a sequence, allowing repetitions.
For a pair $(i,O)$ occurring at step $n$, choose a point in
$B_n\cap\overline{f(O)}$ distinct from all earlier choices and assign
it to $E_i$. The three sets $E_i$ are disjoint and closed. Indeed
every point of $X$ lies outside some $B_n$ and thus has an open
neighbourhood meeting only finitely many choices. Individual choices
are closed by $T_1$.

If $V_i$ is an open set containing $E_i$, then $f^{-1}(V_i)$ meets
every member of $\mathcal B$ by construction. Now shrink the cover
formed by the three open sets
$$
X\setminus\bigcup_{j\ne i}E_j,\qquad i=1,2,3,
$$
to an open cover $V_1,V_2,V_3$ with empty triple intersection. Each
$V_i$ still contains $E_i$. This is impossible since their inverse
images give three dense relatively open sets on the nonempty space $C$.
$\blacksquare$

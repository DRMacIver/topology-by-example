---
name: 'Compact sections indexed by the countable ordinals obstruct contraction'
kind: general
concerns:
  properties: [compact, t2, completely-normal, contractible]
status: lean
lean: TopologyByExample.OrdinalContraction.Tower.not_nullhomotopic
---
## Statement

Suppose a [Hausdorff](../properties/t2.md) space $X$ contains an increasing
family $(K_\alpha)_{\alpha<\omega_1}$ of [compact](../properties/compact.md)
sets. Put $F=\bigcup_\alpha K_\alpha$. Assume that every $K_\alpha$ is
open in $F$ and is a proper subset of $F$.

Then no embedding of $X$ into a
[completely normal](../properties/completely-normal.md) Hausdorff space
can be deformed to a constant map.

## Proof

Identify $X$ with its image in the ambient space $Y$. Suppose
$H\colon[0,1]\times X\to Y$ is a homotopy with $H_0(x)=x$ and $H_1$
constant. Write $H_t(x)=H(t,x)$. Closures of subsets of $Y$ are taken in
$Y$ unless otherwise indicated. At each cut $\alpha$ we have a disjoint union
$$
\overline F=K_\alpha\cup\overline{F\setminus K_\alpha}
$$
of closed sets. Indeed, $K_\alpha$ is compact in $Y$ and open in $F$.

### Refining closed sets

Call a subset $Z$ of $X$ large if $Z\cap F$ meets the complement of
every $K_\alpha$. Discarding an initial section of $F$ preserves largeness.
To do this while keeping $Z$ closed in $X$, intersect it with
$X\cap\overline{F\setminus K_\alpha}$.

Every countable decreasing family of large closed sets has large
intersection. Fix $\alpha$ and choose in each member a point of
$F\setminus K_\alpha$. All these points belong to a single $K_\beta$,
since a countable set of countable ordinals has a countable upper bound.
The sets of the family therefore have a common point in the compact set
$K_\beta\cap\overline{F\setminus K_\alpha}$. Also, in any countable cover
of a large set, one member meets that set in a large set, by the same
bound on countable sets of ordinals.

### Leaving the initial closed set

Begin with $Z=X$. For each rational time $t$ in turn, intersect the
current set with $H_t^{-1}(\overline F)$ if the intersection is large.
Otherwise discard an initial section containing all points of $F$ in
that intersection. Taking the intersection of the successive choices
gives a large closed $Z$. At each rational time, either all trajectories
from $Z\cap F$ lie in $\overline F$ or all lie outside it.

Let $G$ be the open set of times when some trajectory from $Z\cap F$
lies outside $\overline F$. If $G$ were empty, every such trajectory
would stay on its original side of every cut by connectedness of the
time interval. There are points of $Z\cap F$ on opposite sides of some
cut, so their trajectories could not have the same endpoint.

Put $s=\inf G$. Since $0\notin G$ and $G$ is open, all trajectories
from $Z\cap F$ stay in $\overline F$ through time $s$. Thus
$b(x)=H_s(x)$ satisfies
$$
b(x)\in K_\alpha \quad\Longleftrightarrow\quad x\in K_\alpha
\qquad(x\in Z\cap F).
$$
In particular $b(x)\in F$. Choose rational $t_n\in G$ tending to $s$
and put $g_n=H_{t_n}$. Each $g_n$ sends all of $Z\cap F$ outside
$\overline F$.

### Avoiding one time at a time

We refine $Z$ to a large closed $W$ such that
$$
b(x)\notin\overline{g_n(W\cap F)}
\qquad(x\in W\cap F,\ n\in\mathbb N).
$$
Work through the times in order and take the intersection. At time
$t_n$ let $V$ be the current large closed set.

Suppose some closed $D\subseteq Y$ misses $F\setminus K_\alpha$ for
some $\alpha$ and $V\cap g_n^{-1}(D)$ is large. Retain that intersection
and discard $K_\alpha$. All the remaining positions $b(x)$ for $x\in F$
are outside $D$, while $g_n(x)\in D$ for those same $x$.

Otherwise fix any $x\in V\cap F$. Choose $\alpha$ with $b(x)\in K_\alpha$
and a closed neighbourhood $D$ of $b(x)$ missing $F\setminus K_\alpha$.
This is possible by [regularity](../properties/regular.md) and the
separation at the cut. Then all points of $V\cap F$ mapped into $D$ by
$g_n$ lie in some $K_\beta$. The compact image $g_n(V\cap K_\beta)$
misses $\overline F$, so removing it from $D$ gives a neighbourhood of
$b(x)$ missing $g_n(V\cap F)$. We can keep all of $V$ in this case.

### Marking points

For each $\alpha<\omega_1$ take the intersection $V$ of $W$ with all
the earlier continuation sets. We will choose these sets closed, large
and decreasing. Choose $\lambda_\alpha$ with all earlier marked points
in $K_{\lambda_\alpha}$ and mark a point
$x_\alpha\in V\cap F$ outside $K_{\lambda_\alpha}$. Put
$b_\alpha=b(x_\alpha)$.

Choose $\beta$ with $b_\alpha\in K_\beta$ and a closed neighbourhood
$D$ of $b_\alpha$ missing $F\setminus K_\beta$. Discard $K_\beta$
from $V$ as above. Each remaining $z\in V\cap F$ has $b(z)\notin D$,
so $g_n(z)$ eventually misses the interior of $D$. The closed sets
$$
\bigcap_{n\ge m}g_n^{-1}(Y\setminus\operatorname{int}D)
\qquad(m\in\mathbb N)
$$
therefore cover all these points.

Choose one whose intersection with the remaining $V$ is large. Use
this intersection as the next continuation set $V_\alpha$. For the
finitely many $n<m$, shrink the neighbourhood of $b_\alpha$ using the
choice of $W$. We now have
$$
b_\alpha\notin\overline{\bigcup_n g_n(V_\alpha\cap F)}.
$$

### The separation contradiction

Put
$$
L=Z\cap F\cap\bigcap_\alpha(K_{\lambda_\alpha}\cup V_\alpha),
\qquad A=\bigcup_n g_n(L),\qquad B=\{b_\alpha:\alpha<\omega_1\}.
$$
We have $A\cap\overline B=\varnothing$ since $A$ misses $\overline F$.
For the other direction, fix $\alpha$. The contribution to $A$ from
$V_\alpha\cap F$ stays away from $b_\alpha$ by construction. The rest
is contained in the compact set
$$
H\left((\{s\}\cup\{t_n:n\in\mathbb N\})\times
         (Z\cap K_{\lambda_\alpha})\right).
$$
This set also misses $b_\alpha$. At $s$ its points belong to
$K_{\lambda_\alpha}$, while at the other times they are outside
$\overline F$. Thus $B\cap\overline A=\varnothing$.

Complete normality gives disjoint open sets $U\supseteq A$ and
$V\supseteq B$. For every $\alpha$ the sequence $g_n(x_\alpha)$ is eventually in $V$. The closed subsets of $X$
$$
C_m=\bigcap_{n\ge m}g_n^{-1}(Y\setminus U)
$$
therefore cover the marked points. These sets all miss $L$.

Some $C_m$ contains marks with infinitely many distinct indices. Choose
a sequence of such marks without repetitions. They all lie in one
compact section, so have a cluster point in $C_m\cap Z\cap F$. For
every $\alpha$, earlier marks lie in $K_{\lambda_\alpha}$ and later
ones in $V_\alpha$. Thus all but at most one term belong to the closed
set $K_{\lambda_\alpha}\cup V_\alpha$, which therefore contains the
cluster point. This places it in $L$, a contradiction. $\blacksquare$

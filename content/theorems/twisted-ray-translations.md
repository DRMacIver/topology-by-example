---
name: Translations on a line bundle over the ray surface
kind: general
concerns: {properties: [locally-n-euclidean, gdelta-diagonal, perfectly-normal, hereditarily-separable]}
status: lean
lean: TopologyByExample.ChartDiagonal.translations
---
## Statement

Fix an enumeration $(a_i)_{i<\omega_1}$ of the reals without
repetition and let $S$ have the [strip charts](ray-surface-charts.md)
$(x,z_i)$ on $U_i$ and collapse map $c$ constructed there from this
enumeration and a listing of the nonempty countable subsets of $S$ in
$\omega_1$ steps.
The enumeration already gives [the continuum hypothesis](../axioms/ch.md).
Write $R_a=\{a\}\times[0,\infty)$.

There are functions $g_i:U_i\to\mathbb R$ with continuous differences
on overlaps such that, for every $N,\varepsilon>0$, each point of $U_i$
has a neighbourhood on which
$$
g_i(x,v)-g_i(x,u)\ge N(v-u)-\varepsilon
\qquad(0\le u\le v).
$$
Give the set $X=S\times\mathbb R$ the open charts
$(x,z_i(p),t+g_i(p))$ for $p=(x,y)\in U_i$. For every countable
$D\subseteq X$ and all sufficiently late $i$,
$$
(a_i,1)\in\overline{c_X(D)}\quad\Longrightarrow\quad
R_{a_i}\times\mathbb R\subseteq\overline D,\qquad c_X(p,t)=c(p).
$$

## Proof

List the nonempty countable subsets of $X$ in $\omega_1$ steps.
At each stage we first enforce the inequalities, then choose an
additional translation constant along each ray to meet all earlier
closure requirements.

*Combining the previous translations.* At stage $i$ let $a=a_i$.
The union of the previous domains is metrizable as an open subset
of $U_i$. Take a locally finite partition of unity $(\rho_j)_{j<i}$
subordinate to the previous charts on their union. There set
$g=\sum_{j<i}\rho_jg_j$, extending by zero elsewhere. On $U_k$ for
$k<i$ the difference
$$g-g_k=\sum_{j<i}\rho_j(g_j-g_k)$$
is continuous. In each summand only the overlap with $U_j$ matters.
The local inequalities pass to $g$ since a continuous change has
oscillation less than $\varepsilon/2$ near the point and the original
inequality holds with error $\varepsilon/2$. Off the earlier domains,
points with $y<0$ have a neighbourhood disjoint from every ray.
This also handles the initial stage.

*Controlling the slopes.* Let $d(p)$ be the distance from $c(p)$
to $(a,1)$. On $U_i\setminus R_a$ put
$$g_i(p)=g(p)+L(d(p))z_i(p)+F(d(p)),$$
and put $g_i=0$ on $R_a$. We will choose $L,F$ continuous on
$(0,\infty)$, so differences with all previous translations remain
continuous on their domains. For $y\ge0$ one has $d(x,y)=|x-a|$,
so $F$ cancels when comparing points of one ray.

Set $r_n=1/(n+1)$. In the $(x,z_i)$ coordinates take the compact box
$$
r_n\le |x-a|\le1,\qquad r_n\le z_i\le1-r_n.
$$
The local estimates for $g$ with $N=n+1$ and error $r_n$ give an
open cover of this box. Choose a Lebesgue number $\delta_n>0$.
Along a ray in the box, partition a vertical interval into steps
of height $\delta_n/2$ and a last step of at most that height.
This is possible because $z_i$ varies continuously and strictly along
the ray. Each step costs at most $r_n$ in the estimate. The added
linear term pays for every full step if $L\ge C_n=2r_n/\delta_n$,
leaving at most one error $r_n$ for the entire interval.

Choose a continuous $L$ with $L(d)\ge C_n$ whenever $0<d\le2r_n$.
For instance, at $2r_n$ use $\max_{k\le n}C_k$, interpolate linearly
and extend constantly to the right. Near any fixed point over $a$,
restrict heights to an interval with closure in $(0,1)$. Every
sufficiently close different ray lies at distance
$r_n\le |x-a|\le 2r_n$ for some $n$ as large as needed. Its points
in that interval are in the box. Taking $n+1\ge N$ and $r_n\le
\varepsilon$ gives the required inequality. On $R_a$ itself restrict
the interval further so that $N(v-u)\le\varepsilon$, using the
continuous inverse of the height on that vertical line.

*Forcing closure.* Consider all earlier listed $D$ whose base points
lie in $U_i$, avoid $x=a$, and have closure in $S$ containing $R_a$.
For each such $D$ and each rational open box in the new coordinates
meeting the lifted ray, require one point $(p,t)\in D$ to enter the
box. Its first two coordinates can be chosen in the desired intervals
with $d(p)>0$ arbitrarily small, by the closure condition and continuity
of $d$. Prescribe $F(d(p))$ to put the last coordinate in the third
interval. There are countably many requirements. For an infinite list
choose the distances strictly decreasing to zero. A finite list just
needs distinct distances. In either case the marked set is closed
discrete in $(0,\infty)$, and the prescribed values extend continuously
by interpolation. For no requirements take $F=0$.

The chart changes translate the last coordinate by continuous
differences, so they give compatible open charts for $X$. Given
nonempty countable $D$, take $i$ beyond its listing and all horizontal
coordinates of its points. Take $i$ also sufficiently late for the
[base closure test](ray-surface-charts.md) applied to its base points.
Then $(a_i,1)\in\overline{c_X(D)}$ implies that the base points approach
the entire ray. The requirements at stage $i$ give the desired
closure in $X$. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.KnasterKuratowskiFan.fixedPointProperty
---
Write $p$ for the apex, $C$ for the Cantor set and $E$ for the
[endpoints of the deleted intervals](results/endpoints.md). Suppose
$f$ is a continuous self-map with $q=f(p)\ne p$. We show that $f(q)=q$.

For a clopen set $V\subseteq C$ and a rational $0\le a<1/2$, take the
sector consisting of $p$ and all the points $\ell(c,y)$ with $c\in V$
and $y\ge a$. This sector is connected. Indeed, first contract the
[connected fan](connected.md) towards $p$ by the factor $1-2a$.
Heights change by $y\mapsto a+(1-2a)y$, which preserves rationality in
both directions. Then collapse the directions outside $V$ to $p$.
The direction coordinate is continuous off $p$, so this collapse is
continuous there. It is continuous at $p$ since it never increases the
distance to $p$. The sector is the image of the resulting map.

Whenever the image of such a sector misses $p$, the image must be
$\{q\}$, since [deleting the apex leaves a totally disconnected space](results/dispersion-point.md).
In particular $f$ equals $q$ throughout some top sector with $V=C$,
by continuity at $p$ and the bound $d(\ell(c,y),p)\le 1/2-y$ in the maximum metric.

For real $r$ let $U_r$ consist of the directions $c$ with a point
$\ell(c,y)$ of height $y>r$ where $f$ differs from $q$. Each $U_r$
is open in $C$. Indeed, in the parameter plane the strict conditions
hold on a relative neighbourhood, and every nearby direction has
admissible heights dense in $[0,1/2]$. Suppose $f(q)\ne q$. Then
$U_0$ is nonempty, since a witness at height zero can be moved slightly
up its own leg.

For $c\in U_0$ put
$$t(c)=\sup\{r:c\in\overline{U_r}\}.$$
This is positive and bounded away from $1/2$ by the constant top sector.
We claim that $\ell(c,t(c))$ is missing from the fan. Otherwise it maps
to $q$, by approaching it from above on the same leg. Write $t=t(c)$.
Continuity gives $\varepsilon>0$ and a neighbourhood of $c$ in which
all points at heights within $\varepsilon$ of $t$ have images different
from $p$. Since $c\notin\overline{U_{t+\varepsilon/2}}$, we can shrink
that neighbourhood so that all higher points above $t+\varepsilon/2$
map to $q$. Choose a clopen neighbourhood $V$ of $c$ inside it and a
rational $a$ between $\max(0,t-\varepsilon)$ and $t$. The sector for
$V,a$ now has image missing $p$, so it maps entirely to $q$.
Thus $V$ misses $U_a$, contradicting $a<t$.

It follows that for $c\in U_0\setminus E$, the height $t(c)$ is rational.
Consequently the closed sets
$$D_r=\left(\bigcap_{s<r}\overline{U_s}\right)\setminus U_r,
\qquad r\in\mathbb Q,$$
cover $U_0\setminus E$. As $C$ is compact metrizable without isolated
points and $E$ is countable, the Baire category theorem gives some $D_r$
whose interior meets $U_0$. Choose an endpoint $c$ in that intersection
using density of $E$. Membership in $D_r$ gives $t(c)\ge r$, and being
interior excludes $c$ from $\overline{U_r}$, giving $t(c)\le r$. But
the rational height $r$ is present over that endpoint, contradicting
the claim. $\blacksquare$

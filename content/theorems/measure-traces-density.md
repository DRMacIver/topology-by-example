---
name: 'Choosing point ultrafilters by a common family of radii'
kind: general
concerns:
  properties: [zero-dimensional, extremally-disconnected]
status: lean
lean: TopologyByExample.BooleanSierpinski.density_ultrafilters
---
## Statement

Fix an ultrafilter $q$ on positive radii containing $(0,\delta)$ for
every $\delta>0$. For $x\in\mathbb R$ put
$$
d_r(U,x)=\frac{\lambda^*(U\cap[x-r,x+r])}{2r},
$$
where $\lambda^*$ is Lebesgue outer measure. A statement holds for
*$q$-almost all* $r$ if the set of such $r$ belongs to $q$, and
$\lim_q$ denotes the limit along $q$. For each $x$ choose an
ultrafilter $p_x$ on the line extending the filter
$\{U\subseteq\mathbb R:\lim_q d_r(U^c,x)=0\}$. The choices of $q$ and
of the $p_x$ are fixed from now on.

For every $U\in p_x$ there is an $\varepsilon>0$ with
$d_r(U,x)\geq\varepsilon$ for $q$-almost all $r$. In particular
no null set belongs to $p_x$.

## Proof

Subadditivity gives closure of the specified family under finite
intersections. It is upward closed and excludes the empty set, so
the extension exists. If the lower bound failed, the ultrafilter
property of $q$ would give $d_r(U,x)<\varepsilon$ for $q$-almost
all $r$, for each $\varepsilon>0$. Then $U^c\in p_x$, impossible.
A null set has $d_r(U,x)=0$ for all $r$, so it is not in $p_x$. $\blacksquare$

Every neighbourhood of $x$ belongs to $p_x$. Also, for each fixed
measurable $U$, membership $x\in U$ agrees almost everywhere with
$U\in p_x$. Indeed the Lebesgue density theorem applied to $U$
and its complement gives the ordinary limits of the two fractions
at almost every point.

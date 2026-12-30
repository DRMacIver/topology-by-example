---
name: 'Choosing point ultrafilters by a common family of radii'
kind: general
concerns:
  properties: [zero-dimensional, extremally-disconnected]
status: lean
lean: TopologyByExample.BooleanSierpinski.positive_fraction
---
## Statement

Fix an ultrafilter $q$ on positive radii containing $(0,\delta)$ for
every $\delta>0$. For $x\in\mathbb R$ put
$$
d_r(U,x)=\frac{\lambda^*(U\cap[x-r,x+r])}{2r},
$$
where $\lambda^*$ is Lebesgue outer measure. Extend the filter
$\{U:\lim_q d_r(U^c,x)=0\}$ to an ultrafilter $p_x$ on the line.

For every $U\in p_x$ there is an $\varepsilon>0$ with
$d_r(U,x)\geq\varepsilon$ for $q$-almost all $r$. In particular
no null set belongs to $p_x$.

## Proof

Subadditivity gives closure of the specified family under finite
intersections. It is upward closed and excludes the empty set, so
the extension exists. If the lower bound failed, the ultrafilter
property of $q$ would give $d_r(U,x)<\varepsilon$ for $q$-almost
all $r$, for each $\varepsilon>0$. Then $U^c\in p_x$, impossible.

Every neighbourhood of $x$ belongs to $p_x$. Also, for each fixed
measurable $U$, membership $x\in U$ agrees almost everywhere with
$U\in p_x$. Indeed the Lebesgue density theorem applied to $U$
and its complement gives the ordinary limits of the two fractions
at almost every point. $\blacksquare$

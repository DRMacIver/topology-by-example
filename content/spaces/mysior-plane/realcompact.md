---
value: false
status: lean
lean: TopologyByExample.CoverMore.mysior
---
We show that for each continuous $f\colon X\to\mathbb R$ there is a bound on $|f(x,0)|$ valid for a residual set of real coordinates $x$. Here residual means containing a countable intersection of dense open subsets of the Euclidean line.

**Shifting a bound.** Let $G$ be open in $X$. Suppose that for some $\varepsilon>0$ the set of $a$ with $U_\varepsilon(a)\subseteq G$ is dense in an open interval $J$. For $x\in J$ and $d=1$ or $\sqrt 2$, both $(x+d,0)$ and $(x-d,0)$ lie in $\overline G$. Indeed for $0<t<\min(\varepsilon,\delta)$ the slanted segment at $a$ meets the vertical one at $a+d+t$, at height $t$ for $d=1$ and $-t$ for $d=\sqrt 2$. For the first point choose an allowed $a=x-t$ and for the second choose an allowed $a=x+t$. In each case $U_\varepsilon(a)$ meets the $\delta$-neighbourhood of the desired point.

On the whole line take the countable cover by the sets
$$A_n=\{a:U_{1/(n+1)}(a)\subseteq\{|f|<n\}\},\qquad n\ge1.$$
This covers by continuity. By the Baire theorem some $A_n$ is dense in a nonempty open interval. Shifting by $1$ gives a nonempty open interval $I$ where $|f(x,0)|\le n$.

Suppose now that $|f(x,0)|\le r$ throughout a nonempty open interval $W$ and $s>r$. Use the same countable cover argument on $W$, replacing $\{|f|<n\}$ by $\{|f|<s\}$ and varying only the radii. Some nonempty open subinterval $J$ has a dense set of allowed centres with a common radius. The shift argument shows that $|f(x,0)|\le s$ throughout each of $J\pm1$ and $J\pm\sqrt 2$.

**From an interval to the line.** For each $g\in\mathbb Z+\sqrt 2\,\mathbb Z$ and nonempty open subinterval $W$ of $I$, some nonempty open subinterval $V$ of $W$ has $|f(x,0)|\le n+1$ on $V+g$. Indeed write $g$ as a finite sum of the allowed shifts, divide the increase from $n$ to $n+1$ among the steps, and shrink the interval at each step. This subgroup is dense by irrationality of $\sqrt 2$. Thus for any nonempty open interval $O$ we can choose $g$ and $W$ with $W+g\subseteq O$. The axis coordinates satisfying the bound $n+1$ are therefore dense. By the [closure property on the axis](results/closures-on-the-axis.md) applied to $\{|f|<n+2\}$, the bound $n+2$ holds on a residual set.

**Failure of realcompactness.** Extend the filter of residual sets to an ultrafilter on $\mathbb R$ and map it onto the axis. Under each continuous real-valued function its image contains a compact interval as a member and thus converges. If the plane were realcompact, its evaluation map would be a closed embedding, so coordinatewise convergence would force the ultrafilter to converge in the plane. Its limit must belong to the closed axis. But every axis point has a neighbourhood meeting the axis in just that point, and the ultrafilter contains the complement of every singleton. This is impossible. $\blacksquare$

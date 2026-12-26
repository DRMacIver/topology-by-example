---
name: Continuous maps into T₁ spaces
order: 1
status: lean
lean: TopologyByExample.IntervalTracks.functions
---
## Statement

Put $\pi(r_x)=x$ and $\pi(v_{t,b})=\pi(\ell_{t,b})=t(b)$. A map $g$
from the space of tracks to a $T_1$ space is continuous if and only
if $g=f\circ\pi$ for some continuous $f$ on the usual interval.

## Proof

The inverse image under $\pi$ of an open set meets each track in
an open set by continuity of the track and contains the links of
all its endpoints. Thus $\pi$ is continuous, proving one direction.

Conversely, suppose $g$ is continuous. Each endpoint belongs to the
closure of its link. Singletons in the target are closed, so $g$ has
the same value on a link and both endpoints. Hence $g=f\circ\pi$
where $f(x)=g(r_x)$.

Given $x_n\to x$ in the interval, put $t(n)=x_n$ and $t(p)=x$. This
defines a track since the ultrafilter contains all cofinite sets.
If all $f(x_n)$ lie in a closed set $F$, then $f(x)$ does too,
by continuity of $g$ on this copy of $B$ and density of $\mathbb N$
in $B$. Thus $f^{-1}(F)$ is sequentially closed, hence closed in
the interval.
$\blacksquare$

---
name: Small-fiber maps onto the interval
status: lean
lean: TopologyByExample.PseudoArcConstruction.arc_like_diameter
---
## Statement

For every $\varepsilon>0$ there is a continuous surjection
$f:P\to[0,1]$ whose fibers all have diameter less
than $\varepsilon$. Thus $P$ is arc-like.

## Proof

Choose a stage with metric crookedness bound $\varepsilon/2$, and let $h$
be its plane chart. Define
$$f(x)=\max\{0,\min\{1,\pi_1(h^{-1}(x))\}\}.$$
This is continuous. The retained points $(0,0)$ and $(1,0)$ have images
$0$ and $1$, respectively; connectedness of $P$ makes $f$ surjective.

Two points of the straight chain with the same first coordinate belong to
a common link, because all links have the same vertical interval. Clamping
introduces only two further possibilities. If both first coordinates are
nonpositive, both points lie in the first link: every other link starts
strictly to the right of zero. If both are at least one, both lie in the
last link. Thus each pair in a fiber of $f$ belongs to a common transported
link. Each pair in a fiber is at distance less than $\varepsilon/2$, so its
diameter is at most $\varepsilon/2<\varepsilon$. $\blacksquare$

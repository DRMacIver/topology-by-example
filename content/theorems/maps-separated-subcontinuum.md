---
name: Separating the images of a subcontinuum
kind: general
concerns: {properties: [compact, connected, metrizable, t2]}
status: lean
lean: TopologyByExample.separating_continuum_or_swap
---
## Statement

Let $X$ be compact, connected and Hausdorff and $Y$ a metric space.
Suppose $f,g:X\to Y$ are distinct continuous maps with $f$ nonconstant.
There is a subcontinuum $B$ of $X$ with $f(B)\cap g(B)=\varnothing$
on which at least one of $f,g$ is nonconstant.

## Proof

Choose $x$ with $f(x)\ne g(x)$ and $y$ with $f(y)\ne f(x)$.
Set
$$
D(z)=\max\{d(f(z),f(x)),d(g(z),g(x))\}
$$
and take $0<r<\min\{D(y),d(f(x),g(x))/2\}$. Let $B$ be the
component of $x$ in the compact set $\{D\le r\}$. Its two images
are contained in disjoint closed balls.

By boundary bumping $B$ meets $\{D=r\}$. Indeed otherwise it
has a clopen neighbourhood in $\{D\le r\}$ missing $\{D=r\}$,
since in a compact Hausdorff space components are intersections of
clopen neighbourhoods. This neighbourhood would also be clopen in
$X$, containing $x$ and missing $y$. Hence $D$ varies on $B$, so
one of the maps varies there. $\blacksquare$

---
name: Fences with a common point at infinity have the fixed-point property
kind: general
concerns: {properties: [fixed-point-property]}
status: lean
lean: TopologyByExample.FenceArms.fixed
---
## Statement

For every index set $I$ and every free ultrafilter on $\mathbb N$, the
[space of fences with a common point at infinity](ultrafilter-fence-arms.md)
has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Suppose a continuous self-map $f$ has no fixed point. Then
$f(p)=(i,m)$ for some arm $i$. The inverse image of the finite [principal open set](ultrafilter-fence-arms.md) at $(i,m)$ is a neighbourhood of $p$. It
contains points arbitrarily far out on that same arm. Indeed
a small set meets some large set in only finitely many points, and
a large set has infinitely many points on each arm.
Hence some $(i,n)$ maps to $(i,k)$ with $k\le m+1<n$.

Along an arm, consecutive points are comparable in the specialization
order. Their images must stay comparable. The extra point is incomparable
with every arm point, since the latter has a finite open neighbourhood
missing $p$ and any single arm point can be avoided at $p$. Thus,
working back from $(i,n)$ to $(i,0)$, all images stay in arm $i$
and move by steps of size at most one.

Write $f(i,j)=(i,g(j))$ on this segment. Then $g(0)>0$ while
$g(n)<n$. A change from $g(j)>j$ to $g(j+1)<j+1$ in one step
would interchange two adjacent points. This reverses their strict
order, contrary to continuity. Some $g(j)=j$ follows. $\blacksquare$

---
name: 'Assigning whole orbits'
order: 28
status: lean
lean: TopologyByExample.JonesGraph.Stable.extend_many
---
## Statement

Call a homeomorphism of the plane a *skew map* here if it has the form
\[
(x,y)\longmapsto(g(x),a(x)y+b(x)),
\]
where $g$ is an increasing $C^1$ diffeomorphism and $a,b$ are continuous
with $a>0$. These maps form a group. Let $G$ be a subgroup preserving
a partial graph $S$ with domain $\pi[S]$. Assume the following
*stabilizer condition*. At each $x\notin\pi[S]$, any member of $G$
whose horizontal map fixes $x$ fixes the whole vertical over $x$
pointwise.

Choose points over coordinates outside $\pi[S]$ in pairwise distinct
horizontal $G$-orbits. Adjoining their entire $G$-orbits leaves a
partial graph preserved by $G$ with the same stabilizer condition.

## Proof

The domain and its complement are invariant under all horizontal
maps since $G$ is closed under inversion. New points therefore have
first coordinates outside the old domain. Two new points over the
same coordinate must be images of the same chosen point $p$ by maps
$u,v\in G$, since the chosen orbits are distinct. Now $v^{-1}u$ fixes
the first coordinate of $p$, hence fixes $p$ by the stabilizer
condition. This proves uniqueness. The enlarged set is invariant by
construction, and the stabilizer condition is needed at fewer
coordinates. $\blacksquare$

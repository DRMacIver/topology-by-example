---
name: 'Three possibilities for the interior'
status: lean
lean: TopologyByExample.trichotomy_interior_filledJuliaSet
order: 7
---
## Statement

The interior of $K_c$ is empty, homeomorphic to $\mathbb C$, or
homeomorphic to $\mathbb N\times\mathbb C$ with $\mathbb N$ discrete.

## Proof

Put $U=\operatorname{int}K_c$. Its complement is the closure of
[the connected exterior](../../quadratic-julia-sets/results/connectedness.md).
Thus every simple closed curve in $U$ encloses only points of $U$ and each
component is simply connected. Each is a bounded open set, hence
homeomorphic to the plane by the Riemann mapping theorem. The components
are open and there are at most countably many by second countability.

Continuity and openness of $f_c$ give $f_c^{-1}(U)=U$. If there are finitely
many components, surjectivity makes the induced map of components a permutation.
Every component then has connected inverse image. A component missing $c$
would admit a holomorphic square root of $z-c$, splitting its inverse image
into two disjoint open sheets. Thus every component contains $c$, so there
is at most one. $\blacksquare$

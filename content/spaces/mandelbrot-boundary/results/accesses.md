---
name: 'External rays and components after deletion'
status: lean
lean: TopologyByExample.encard_parameterRays
order: 8
---
## Statement

For $p\in B$, the number of external rays landing at $p$ is the number
of components of $M\setminus\{p\}$, counting all infinite sizes as $\infty$.

## Proof

Write $A=\gamma^{-1}(p)$ for the closed nonempty fibre of the
[landing map](rays.md). It contains no open arc, by Schwarz reflection across any
such arc applied to the holomorphic function $\Phi-p$ with zero boundary values.

*Components in the two spaces.* Each component of $S^1\setminus A$ maps into one
component of $M\setminus\{p\}$. Every latter component meets $B\setminus\{p\}$.
Indeed an interior point can be joined along a straight ray to its first exit from
the interior, choosing a direction that avoids $p$. Thus all components occur.

To see that different open arcs give different components, put one arc on one side
and the remaining arcs on the other. On the closed exterior of the disc with $A$
removed, use Urysohn separation to choose a continuous real function $h$ taking
values $0$ and $1$ on the two sides of the punctured circle and zero for $|w|\ge2$.
Transport $\exp(2\pi i h)$ to the exterior of $M$ by $\Phi$, and put it equal to $1$
on $M\setminus\{p\}$ and at infinity. This is continuous. For exterior points tending
to a point of $B\setminus\{p\}$, every cluster point of the bounded inverse
coordinates lies in $S^1\setminus A$, where the exponential is one.

The sphere minus $p$ is simply connected, so this circle-valued map has a continuous
real lift. On the exterior the lift pulled back by $\Phi$ differs from $h$ by a
constant integer, by connectedness. Passing to radial limits shows that the lift
differs by one on images from opposite sides. On $M\setminus\{p\}$ it is integer
valued, hence constant on each component. This separates the two images.

*Counting arcs.* Deleting a finite nonempty set from a circle leaves as many open
arcs as deleted points. An infinite closed set of empty interior leaves infinitely
many arcs, since otherwise the endpoints of finitely many arcs would exhaust it. $\blacksquare$

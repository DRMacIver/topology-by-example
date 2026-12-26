---
name: Homotopy groups from relative lifting of metrizable spaces
kind: general
concerns: {properties: [metrizable, aspherical, simply-connected, path-connected]}
status: lean
lean: TopologyByExample.LiftsMetrizablePairs.homotopyGroupMap_bijective
---
## Statement

Let $f:E\to B$ be continuous and fix $x\in E$.
Suppose $f$ lifts maps from [metrizable](../properties/metrizable.md)
spaces relative to closed subsets. This means that whenever
$g:Z\to B$ is continuous with $Z$ metrizable, $A\subseteq Z$ is
closed and $v:A\to E$ is continuous with $fv=g|_A$, there is
a continuous $u:Z\to E$ with $fu=g$ and $u|_A=v$.

Then $f$ induces a bijection on path components and isomorphisms
$$
 \pi_n(E,x)\longrightarrow \pi_n(B,f(x))
 \qquad(n\geq1).
$$

## Proof

Write $I=[0,1]$. Represent $\pi_n$ by maps from $I^n$ sending
the boundary to the basepoint, modulo homotopy relative to the
boundary. For $n=0$ use the one-point cube with empty boundary,
which gives path components.

*Surjectivity.* Lift a representing map from $I^n$ with prescribed
constant value $x$ on the boundary. The lift represents a preimage.

*Injectivity.* Suppose two representing maps $a,b:I^n\to E$ have
images related by a homotopy fixing the boundary. Lift this homotopy
from $I\times I^n$ with prescribed values $a,b$ on the two ends
and $x$ on $I\times\partial I^n$. These prescriptions agree on
overlaps and paste continuously on a finite union of closed sets.
The lift is the required relative homotopy between $a$ and $b$.

For $n\geq1$ the induced bijection respects concatenation of cubes
since it acts by composition. $\blacksquare$

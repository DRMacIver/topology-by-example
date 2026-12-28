---
name: Contracting cubes based at a closed point in a nodec space
kind: general
concerns:
  properties: [nodec, hyperconnected, aspherical]
status: lean
lean: TopologyByExample.NodecSpace.cube_null_of_closed
---
## Statement

Let $x$ be a closed point of a [nodec](../properties/nodec.md) space $X$
and $f\colon I^n\to X$ continuous, where $I=[0,1]$ and $n>0$.
Suppose $f$ takes the boundary to $x$ and every other value
has an open [hyperconnected](../properties/hyperconnected.md)
neighbourhood. Then $f$ is homotopic relative to the boundary
to the constant map at $x$.

## Proof

Write $F=f^{-1}(\{x\})$, a closed set containing the origin.
For each connected component $C$ of $I^n\setminus F$ choose a
point $z_C\in C$. Put
$$
a_C=\max\{a\in I:a z_C\in F\},\qquad
r_C(u)=\min\{1,a_C+u\}z_C.
$$
Then $r_C(0)\in F$, while $r_C(u)\in C$ for $u>0$ because the
last segment of the radius to $z_C$ misses $F$ after $a_C z_C$.
In the supremum metric, $d(r_C(u),F)\le u$.

For $t>0$ define
$$
H(t,z)=
\begin{cases}
x & z\in F,\\
f(r_C(\min\{t,1-t,d(z,F)\})) & z\in C.
\end{cases}
$$
Set $H(0,z)=f(z)$. This fixes $F$ and ends at $x$.

Every $C$ is open by local connectedness, so the formula is
continuous for $t>0$ off $F$. At $z\in F$, let $V$ be any open
neighbourhood of $x$. Then $f^{-1}(V)$ contains a uniform
neighbourhood of the compact set $F$, and the new arguments
of $f$ are at most as far from $F$ as the original ones.

At $(0,z)$ with $z\in C$, take $V$ open about $f(z)$.
The connected set $f(C)$ lies in the union of the hyperconnected
open sets and meets $V$. Therefore [it lies in $\overline V$](nodec-hyperconnected-loops.md).
The set $\partial V\setminus\{x\}$ is nowhere dense, hence closed.
For $t>0$ sufficiently small and $z'$ near $z$, the radial point
approaches $r_C(0)$, so $H(t,z')$ avoids that closed set.
It also misses $x$ and lies in $f(C)$, hence is in $V$.
This proves continuity. $\blacksquare$

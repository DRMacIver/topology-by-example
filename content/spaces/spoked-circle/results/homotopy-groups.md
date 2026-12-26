---
name: The core inclusion is a weak homotopy equivalence
status: lean
lean: TopologyByExample.SpokedCircle.bijective_homotopyGroupMap_core
order: 5
---
## Statement

For any set $N$ put
$\partial I^N=\{u\in I^N : u_i\in\{0,1\}\text{ for some }i\in N\}$.
For a pointed space $(Y,y)$ consider maps $I^N\to Y$ taking
$\partial I^N$ to $y$, up to homotopies fixing this boundary.

For every $N$ and $z\in A$, composition with $j$ gives a bijection
between these classes for $(A,z)$ and for $(X,j(z))$.

## Proof

Composition with $\pi$ preserves the boundary condition and homotopies
relative to it. It is a left inverse since $\pi\circ j$ is the identity.

The cube $I^N$ is locally connected. Its basic boxes with relatively
open interval factors are path connected by straight lines, which
are continuous coordinatewise. Thus
[deformation into the core](homotopy-into-core.md), applied with
$S=\partial I^N$, gives a homotopy relative to the boundary from any
such $f\colon I^N\to X$ to $j\circ\pi\circ f$. This proves that
composition with $\pi$ is also a right inverse. $\blacksquare$

Taking $N$ empty gives a bijection on path components. For $N$ of
finite positive size $n$ the bijection is a group isomorphism on
$\pi_n$, since postcomposition commutes with concatenation in any
coordinate. Thus $j$ is a
[weak homotopy equivalence](../../../glossary/homotopy-and-retract.md).

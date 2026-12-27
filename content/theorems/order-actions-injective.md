---
name: Extending actions detects loops in an ordered space
kind: general
concerns: {properties: [aspherical, simply-connected]}
status: lean
lean: TopologyByExample.KanThurston.Extends.injective
---
## Statement

Let $f:X\to Y$ be a monotone map of partially ordered sets with their
upper-set topologies. A *flat labelling* of $X$ in a group $G$ assigns
$L_{xy}\in G$ to each $x\le y$ so that $L_{xx}=1$ and
$L_{xz}=L_{yz}L_{xy}$ for $x\le y\le z$.

Say that $f$ *admits extensions of actions* if for every $G$ and
every such labelling there are a nonempty set $A$, a flat labelling
$T$ of $Y$ in the permutation group of $A$, and functions
$d_x:A\to G$ satisfying
$$
d_y(T_{f(x)f(y)}s)=L_{xy}d_x(s)
$$
for $x\le y$ and $s\in A$. If $f$ admits extensions of actions then
$f_*:\pi_1(X,x)\to\pi_1(Y,f(x))$ is injective for every $x$.

## Proof

Transport along a path inside the principal open set above $i$ from
$a$ to $b$ is $L_{ib}L_{ia}^{-1}$. This formula agrees on a smaller
principal open set by flatness. Subdividing paths into pieces in these
open sets defines transport on all paths. For independence of the
choices, refine two subdivisions together, subdividing further within
principal open subsets of the overlaps. The same argument applied to a
subdivision of a homotopy square shows invariance under fixed-endpoint
homotopy. Indeed on each small rectangle the two routes around it give
the same transport. The displayed intertwining equation therefore
holds for all paths and their images under $f$.

Take $G$ to be the group of loops at $x$ modulo homotopy, with the
second loop acting on the left. In the component of $x$ choose a path
from $x$ to each vertex, constant for $x$ itself. To label an edge,
go out along the chosen path, traverse the edge and return along the
other chosen path. Use any path joining the comparable vertices within
the principal open set of the smaller one. This set is contractible,
so the labels satisfy the triangle identity. Use identity labels in
all other components. Transport along a loop at $x$ is its own class,
by cancellation of the chosen paths.

If the image loop is nullhomotopic, its transport fixes any chosen
$s\in A$. The loop class $g$ thus satisfies $g d_x(s)=d_x(s)$ and is
the identity. $\blacksquare$

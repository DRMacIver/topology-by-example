---
name: Strong local homogeneity of Euclidean space
kind: general
concerns: {properties: [strongly-locally-homogeneous, locally-euclidean]}
status: lean
lean: TopologyByExample.LocalModels.euclidean_slh
---
## Statement

For every $n\ge0$ the space $\mathbb R^n$ is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Use the maximum norm. For $r>0$ and $\|a\|\le r/2$ the map
$$
z\longmapsto z+\max(0,1-\|z\|/r)a
$$
takes $0$ to $a$ and fixes every point outside $B(0,r)$.
The added term $g(z)$ has Lipschitz constant at most $1/2$.
For any prescribed image $w$, the contraction $z\mapsto w-g(z)$
has a unique fixed point. These fixed points depend continuously
on $w$, since
$\|(z+g(z))-(z'+g(z'))\|\ge\|z-z'\|/2$.
Thus the map is a homeomorphism.

Take any open ball $U$. The homeomorphisms fixing its complement
act on $U$. For $x\in U$, choose $r>0$ with $B(x,r)\subseteq U$.
Translating the construction to centre $x$ shows that its orbit
contains $B(x,r/2)$. Hence every orbit in $U$ is open. The ball is
connected by convexity, so there is just one orbit. Open balls
form a basis. $\blacksquare$

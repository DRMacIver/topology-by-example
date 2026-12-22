---
name: 'Descending a character along a closed subgroup of a product'
kind: general
status: lean
lean: TopologyByExample.Glasner.graph_lift
concerns:
  properties: [compact, admits-topological-group-structure]
  spaces: [circle]
---
## Statement

Suppose $G$ and $K$ are groups with topologies and $K$ is
[compact](../properties/compact.md). Let $L$ be a closed subgroup
of $G\times K$ with dense first projection. If a continuous
homomorphism $\chi$ from $K$ to the [circle](../spaces/circle/index.md)
is trivial on $\{k:(1,k)\in L\}$, there is a continuous homomorphism
$\psi$ from $G$ to the circle with $\psi(g)=\chi(k)$ for all
$(g,k)\in L$.

## Proof

The projection to $G$ is closed by compactness of $K$, hence $L$
projects onto $G$. Two choices $k,k'$ over $g$ give
$(1,k^{-1}k')\in L$, so $\chi(k)=\chi(k')$. Thus the required formula
defines $\psi$, and the subgroup law makes it a homomorphism.
For closed $C$ in the circle, $\psi^{-1}(C)$ is the projection of
$L\cap(G\times\chi^{-1}(C))$, which is closed. $\blacksquare$

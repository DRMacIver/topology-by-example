---
name: 'Contracting a mapping cylinder'
kind: general
concerns: {properties: [contractible]}
status: lean
lean: TopologyByExample.IsMappingCylinder.contractibleSpace_iff
---
## Statement

Let $q:[0,1]\times K\to X$ be a quotient map for which every
$(t,s)$ with $t>0$ is alone in its fibre. Call $X$ the mapping
cylinder of the map from the label space $K$ onto the base
$A=q(\{0\}\times K)$ given by $s\mapsto q(0,s)$.
Then $X$ is contractible if and only if $A$ is contractible.

## Proof

Slide each point down to the base. More precisely, put
$$
 H(u,q(t,s))=q(\min(u,t),s).
$$
At height zero the formula fixes the point regardless of its label.
It therefore gives a continuous map on $[0,1]\times X$, since taking
the product with the locally compact Hausdorff interval preserves
quotient maps. As $u$ runs from $1$ to $0$ we obtain a strong
deformation retraction.

*From $A$ to $X$.* If $A$ contracts, follow the deformation by its contraction.

*From $X$ to $A$.* If $X$ contracts, restrict the contraction to $A$ and project the
whole homotopy back onto $A$ by $H(0,-)$. $\blacksquare$

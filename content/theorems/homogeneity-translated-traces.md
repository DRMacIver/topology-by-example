---
name: 'Strong local homogeneity of the translated refinement of a subgroup'
kind: general
concerns:
  properties: [strongly-locally-homogeneous, homogeneous, nodec]
status: lean
lean: TopologyByExample.NodecOrbit.Subgroup.strongly_locally_homogeneous
---
## Statement

For any subgroup $S$ of the Boolean group of branches, the
[translated refinement](translated-nodec-traces.md) $X_r(S)$
is homogeneous and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

For $a\in S$ the translation $\tau_a(x)=a\oplus x$ is an involution
and takes $U^*$ to $(a\oplus U)^*$. Hence it is a homeomorphism.
Translation by $x\oplus y$ sends $x$ to $y$.

The space has a [clopen base](clopen-traces-open-sets.md) and
the labels give a continuous injection into Hausdorff Baire space.
For distinct $x,y$ in a basic clopen set $B$, take disjoint clopen
neighbourhoods $V,W\subseteq B$. With $\tau=\tau_{x\oplus y}$,
let $A=V\cap\tau^{-1}(W)$. The disjoint clopen sets $A,\tau(A)$
contain $x,y$ respectively. Apply $\tau$ on their union and the
identity elsewhere. This is a homeomorphism supported in $B$ and
takes $x$ to $y$. $\blacksquare$

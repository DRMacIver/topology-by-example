---
property: strongly-locally-homogeneous
value: false
when: [higher, splits]
status: lean
lean: TopologyByExample.BernsteinGroup.not_local
lean_proof: 'TopologyByExample.BernsteinGroup.not_local A.property h_splits h_higher'
---
Take distinct $x,y\in X$ and a third point $z$, possible since $X$
has [size continuum](../results/open-size.md). A self-homeomorphism
supported in a neighbourhood of $z$ missing both $x$ and $y$ must
[be the identity](../results/fixed-pair.md). No such maps can act
transitively on that neighbourhood since $z$ is
[not isolated](has-isolated-point.md). $\blacksquare$

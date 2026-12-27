---
property: compact-open-homeo-group
value: true
when: [higher, splits]
status: lean
lean: TopologyByExample.BernsteinGroup.compact_open
lean_proof: 'TopologyByExample.BernsteinGroup.compact_open A.property h_splits h_higher'
---
We first recover each homeomorphism from its values at two fixed
points. Then we check joint continuity of evaluation and inverse
evaluation.

*Recovering the coefficients.* Choose distinct $a,b\in X$ and a
continuous real linear functional $L$ on $V$ with $L(a-b)=1$, by
Hahn–Banach. By the [affine formula](../results/affine.md),
$h(x)=q_hx+c_h$ with
$$
q_h=L(h(a)-h(b))\ne0,\qquad c_h=h(a)-q_ha.
$$
Both depend continuously on $h$ in the compact-open topology, since
evaluation at each fixed point is continuous.

*The operations.* Thus both $(h,x)\mapsto h(x)$ and
$(h,x)\mapsto h^{-1}(x)=q_h^{-1}(x-c_h)$ are continuous, as is
$(g,h,x)\mapsto g(h(x))$. A jointly continuous map $P\times X\to X$
gives a continuous map $P\to C(X,X)$ for the compact-open topology,
by the tube lemma over each compact subset of $X$. Apply this to
composition and inversion, then restrict the codomain to the
homeomorphism group. $\blacksquare$

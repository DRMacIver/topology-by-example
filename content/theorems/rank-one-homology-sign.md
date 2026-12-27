---
name: A homotopy left inverse forces a sign on rank-one homology
kind: general
concerns:
  properties: [finitely-generated-homology, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.CWComplexes.homology_eq_id_or_neg_id
---
## Statement

Suppose $f,g\colon X\to X$ are continuous and $g\circ f$ is homotopic
to the identity. If $n>0$, $H_n(X;\mathbb Z)$ is finitely generated
and $\dim_{\mathbb Q}H_n(X;\mathbb Q)=1$, then $f_*$ on
$H_n(X;\mathbb Q)$ is the identity or its negative.

## Proof

Both $f_*$ and $g_*$ act by scalars since the vector space is
one-dimensional. Each scalar is an
[integer](integral-action-rational-homology.md). Their product is one by
homotopy invariance, so both are units in $\mathbb Z$. $\blacksquare$

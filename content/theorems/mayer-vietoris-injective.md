---
name: Injectivity on a union by Mayer–Vietoris
kind: general
concerns: {properties: [acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.mayerVietoris_injective
---
## Statement

Let $X=U\cup V$ and $Y=S\cup T$ be open covers. Suppose a continuous
$p:X\to Y$ takes $U$ into $S$ and $V$ into $T$. Fix a commutative
coefficient ring and an integer $d\ge 1$. Assume that both restrictions
are injective on $H_d$ and that $U\cap V\to S\cap T$ induces a
surjection on $H_d$ and an injection on $H_{d-1}$. Then $p_*$ is
injective on $H_d$.

## Proof

If $p_*z=0$, then $\partial_Xz=0$ by
[naturality](mayer-vietoris-boundary-naturality.md) and the injection
in degree $d-1$. Hence $z$ is represented by a pair
$(a,b)\in H_d(U)\oplus H_d(V)$. Its image in $H_d(S)\oplus H_d(T)$
lies in the image of the difference map from $H_d(S\cap T)$.
Lift a preimage to $H_d(U\cap V)$. The difference map sends the lift
to $(a,b)$ by injectivity on the two pieces, so exactness gives $z=0$.
$\blacksquare$

---
name: Surjectivity on a union by Mayer–Vietoris
kind: general
concerns: {properties: [acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.mayerVietoris_surjective
---
## Statement

Let $X=U\cup V$ and $Y=S\cup T$ be open covers. Suppose a continuous
$p:X\to Y$ takes $U$ into $S$ and $V$ into $T$. Fix a commutative
coefficient ring and an integer $d\ge 1$. Assume that both restrictions
induce surjections on $H_d$ and injections on $H_{d-1}$, and that
$U\cap V\to S\cap T$ induces a surjection on $H_{d-1}$. Then $p_*$
is surjective on $H_d$.

## Proof

Given $z\in H_d(Y)$, lift $\partial_Y z$ to $w\in H_{d-1}(U\cap V)$.
Its images on the two pieces vanish by injectivity there and exactness
in the target. Thus $w=\partial_X v$ for some $v\in H_d(X)$.
By [naturality](mayer-vietoris-boundary-naturality.md) the difference
$z-p_*v$ has zero boundary and comes from $H_d(S)\oplus H_d(T)$.
Lift these two classes to the corresponding groups of $U,V$. Adding
their images to $v$ gives a preimage of $z$. $\blacksquare$

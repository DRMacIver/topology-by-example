---
name: Adding a homology sphere preserves positive homology
kind: general
concerns: {properties: [compact, topological-manifold, rationally-acyclic]}
status: lean
lean: TopologyByExample.CWConnectedSum.homology_of_sphere
---
## Statement

In the [connected sum over a field](connected-sum-field-homology.md),
keep the same hypotheses on $X,Y,A,B,d,F$, including
$H_d(Y;F)\ne0$. Assume also that $H_j(Y;F)=0$ for $j>0$
with $j\ne d$. Then
$$
H_j(X\mathbin{\#}Y;F)\cong H_j(X;F)\qquad(j>0).
$$

## Proof

In [degree $d$](connected-sum-field-top.md) the top class of
$Y$ suffices. In [other positive degrees](connected-sum-field-homology.md)
the summand $H_j(Y;F)$ vanishes by hypothesis. $\blacksquare$

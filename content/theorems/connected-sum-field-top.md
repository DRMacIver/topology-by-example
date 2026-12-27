---
name: Top homology when one summand has a top class
kind: general
concerns: {properties: [compact, topological-manifold, rationally-acyclic]}
status: lean
lean: TopologyByExample.CWConnectedSum.homology_top
---
## Statement

In the [connected sum over a field](connected-sum-field-homology.md),
assume the same hypotheses on $X,Y,A,B,d,F$, including
$H_d(Y;F)\ne0$. Then
$$
H_d(X\mathbin{\#}Y;F)\cong H_d(X;F).
$$

## Proof

The [splitting](connected-sum-field-homology.md) with $B$ in
place of $Y$ holds also in degree $d$. The punctured manifold
$Y\setminus\{y\}$, where $y$ is the centre of the attached cell,
retracts by deformation onto $B$. It has
[zero top homology](manifold-punctured-top.md), so the only
summand left in this degree is $H_d(X;F)$. $\blacksquare$

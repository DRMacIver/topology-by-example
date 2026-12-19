---
name: "Preserving a relation on a singular homology class under factorisation"
kind: general
concerns:
  properties: [torsion-free-homology, compact, locally-connected, metrizable]
status: lean
lean: TopologyByExample.CurveTests.Factors.lift
---
## Statement

Suppose $X$ passes the [compact factorisation test](compact-test-iteration.md)
for a class $\mathcal C$. For $j>0$ and $m\in\mathbb Z$, let
$v\in H_j(X;\mathbb Z)$ satisfy $mv=0$.
There are $Y\in\mathcal C$, a continuous map $i:Y\to X$ and a class
$w\in H_j(Y;\mathbb Z)$ with $mw=0$ and $i_*w=v$.
This includes every class by taking $m=0$.

## Proof

[Lift the class together with its relation](finite-homology-support.md)
to a compact metrizable locally path connected domain $A$. This gives
$f:A\to X$ and $z\in H_j(A;\mathbb Z)$ with $f_*z=v$ and $mz=0$.
Use the test to write $f\simeq ig$ through $Y\in\mathcal C$.
Put $w=g_*z$. Then $mw=g_*(mz)=0$ and $i_*w=f_*z$ by homotopy
invariance. $\blacksquare$

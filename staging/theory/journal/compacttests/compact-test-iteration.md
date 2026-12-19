---
name: "Iteration of factorisation up to homotopy on compact domains"
kind: general
concerns:
  properties: [compact, locally-connected, metrizable]
status: lean
lean: TopologyByExample.CurveTests.factors_factors_iff
---
## Statement

Given a class $\mathcal C$ of spaces, put $X\in\mathcal T(\mathcal C)$
if for every continuous $f:A\to X$ from a compact metrizable locally
connected space there are continuous maps
$$
A\xrightarrow{g}Y\xrightarrow{i}X,\qquad Y\in\mathcal C,
\qquad f\simeq i\circ g .
$$
Here the homotopy has no basepoint constraint.
Then $\mathcal T(\mathcal T(\mathcal C))=\mathcal T(\mathcal C)$.

## Proof

*From one test to two.* If $X\in\mathcal T(\mathcal C)$, take $X$
itself as the intermediate space for the iterated test and use the
identity as second map.

*From two tests to one.* Given $f\simeq i\circ g$ with intermediate
space $Y\in\mathcal T(\mathcal C)$, apply the test on $Y$ to
$g:A\to Y$. This gives $g\simeq b\circ a$ through a space in
$\mathcal C$. The map $f$ is homotopic to $(i\circ b)\circ a$. $\blacksquare$

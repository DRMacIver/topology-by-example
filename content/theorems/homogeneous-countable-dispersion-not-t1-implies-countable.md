---
name: "Countability from homogeneity and a countable dispersion set"
kind: implication
hypotheses: [homogeneous, has-countable-dispersion-set, ~t1]
conclusion: countable
status: lean
lean: TopologyByExample.FibreRecognition.countable
---
## Statement

A [homogeneous](../properties/homogeneous.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
which fails [$T_1$](../properties/t1.md) is [countable](../properties/countable.md).

## Proof

Write $D$ for the dispersion set and suppose $x\notin D$. For each $z\in D$
choose a homeomorphism $f_z$ taking $z$ to $x$. No point is closed, by
[homogeneity](homogeneous-has-closed-point-implies-t1.md). For $y\notin D$
choose $z\ne y$ in the closure of $\{y\}$. The pair is connected, so
$z\in D$. Its image under $f_z$ is also connected, so $f_z(y)\in D$.
Thus $D$ and the countably many sets $f_z^{-1}(D)$ cover the space. $\blacksquare$

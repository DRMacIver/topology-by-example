---
name: Half-interval extension of a nontrivial space is not Hausdorff
kind: transfer
operator: half-interval-extension
conditions: [arg1.nontrivial]
clauses:
  - [~result.t2]
status: lean
lean: TopologyByExample.HalfIntervalExtension.not_t2Space
---
## Statement

If $X$ has at least two points, then $X \cup (0, 1]$ is not [Hausdorff](../properties/t2.md).

## Proof

Choose distinct points $x, y \in X$. Every open neighbourhood of $x$ contains $(0, \varepsilon_1)$ for some $\varepsilon_1 > 0$, and every open neighbourhood of $y$ contains $(0, \varepsilon_2)$ for some $\varepsilon_2 > 0$, so their intersection meets $(0, \min(\varepsilon_1, \varepsilon_2))$. $\blacksquare$

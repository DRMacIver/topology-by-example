---
name: Strongly locally homogeneous functionally Hausdorff spaces are completely regular
kind: implication
hypotheses: [strongly-locally-homogeneous, functionally-hausdorff]
conclusion: completely-regular
status: lean
lean: TopologyByExample.StrongLocalRegularity.completelyRegular
---
## Statement

A [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[functionally Hausdorff](../properties/functionally-hausdorff.md) space is
[completely regular](../properties/completely-regular.md).

## Proof

Given $x$ in an open set $V$, take an open neighbourhood $U\subseteq V$
of $x$ on which the homeomorphisms fixing every point outside $U$ act
transitively. If $U=\{x\}$ then $U$ is clopen and the indicator of its
complement separates $x$ from the complement of $V$.

Otherwise choose such a homeomorphism $h$ moving $x$. Take a continuous
real function $f$ separating $x$ and $h(x)$. Then $F=f-f\circ h$ vanishes
outside $U$ and $F(x)\ne 0$. Composing with a continuous map from the
real line to $[0,1]$ sending $F(x)$ to $0$ and $0$ to $1$ gives the
required function. $\blacksquare$

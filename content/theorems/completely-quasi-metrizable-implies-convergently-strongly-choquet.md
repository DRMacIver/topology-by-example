---
name: Every completely quasi-metrizable space is convergently strongly Choquet
kind: implication
hypotheses: [completely-quasi-metrizable]
conclusion: convergently-strongly-choquet
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.convergentlyStronglyChoquet
references:
  - {source: de-brecht-quasi-polish, locator: "Theorem 51", note: "first part of the proof"}
---
## Statement

Every [completely quasi-metrizable](../properties/completely-quasi-metrizable.md) space is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

Fix a compatible Smyth-complete quasi-metric. At $(x_n,U_n)$ reply with a forward ball of radius $0<r_n\le 1/(n+1)$ whose double lies in $U_n$. For $j>n$ we have $d(x_n,x_j)<r_n$, so the marks are forward Cauchy. Let $x$ be their symmetric limit.

For fixed $n$, the triangle inequality gives $d(x_n,x)\le r_n$, so $x\in U_n$. For $y\in U_{n+1}$ we have $d(x,y)\le d(x,x_n)+r_n$. This bound tends to zero, giving convergence of the play. $\blacksquare$

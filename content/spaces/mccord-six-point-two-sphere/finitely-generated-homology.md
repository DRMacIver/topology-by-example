---
value: true
status: lean
lean: TopologyByExample.McCordSixPointTwoSphere.finitelyGeneratedHomologySpace
---
## Proof

Using the contractible open covers $X = U_- \cup U_+$ and $E = V_- \cup V_+$ from the proof that $X$ is [not acyclic](acyclic.md), the two-point discrete space $V_- \cap V_+ = \{a_2^-, a_2^+\}$ has $H_k(\{a_2^-, a_2^+\}; \mathbb{Z}) = 0$ for all $k \ge 1$. By the Mayer–Vietoris sequence on $E$, $H_1(E; \mathbb{Z}) \cong \mathbb{Z}$ and $H_k(E; \mathbb{Z}) = 0$ for all $k \ge 2$. Since $X$ and $E$ are path connected, the Mayer–Vietoris sequence on $X$ gives $H_0(X; \mathbb{Z}) \cong \mathbb{Z}$, $H_1(X; \mathbb{Z}) = 0$, $H_2(X; \mathbb{Z}) \cong \mathbb{Z}$, and $H_n(X; \mathbb{Z}) = 0$ for all $n \ge 3$. Thus every $H_n(X; \mathbb{Z})$ is finitely generated and vanishes for $n \ge 3$. $\blacksquare$

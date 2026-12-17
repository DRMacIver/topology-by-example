---
value: true
status: lean
lean: instance
---
## Proof

Because $E_c$ is completely metrizable, a Cantor intersection argument together with compactness of the Cantor cube $(\{0, 1\}^{\mathbb{R}})^{\omega_1}$ shows that $X$ is Baire: given dense open sets $U_n \subseteq X$ and a nonempty open set $V_0 \subseteq X$, we recursively build nested basic open sets in $X$ with shrinking closed balls in $E_c$ inside $U_n$ and finite coordinate constraints on $(\{0, 1\}^{\mathbb{R}})^{\omega_1}$; the centres converge to a limit $b \in E_c$ and compactness yields a fibre point $(b, z) \in V_0 \cap \bigcap_n U_n$. Since $X$ is a dense open Baire subspace of $Y$, $Y$ is also Baire. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.ArrowPointRealLine.contractibleSpace
---
## Proof

We show that $\mathbb{R}^{\pm}$ is homotopy equivalent to the Euclidean line $\mathbb{R}$.

*Continuity of $\rho : \mathbb{R}^{\pm} \to \mathbb{R}$ and the inclusion $\iota : \mathbb{R} \to \mathbb{R}^{\pm}$.* For any open set $U \subseteq \mathbb{R}$ and $z \in \rho^{-1}(U)$, choose $\delta > 0$ with $(\rho(z) - \delta, \rho(z) + \delta) \subseteq U$; then $z \in K_{\rho(z) - \delta/2, \rho(z) + \delta/2} \subseteq \rho^{-1}(U)$, so $\rho$ is continuous. For any basic open set $K_{a,b}$, its preimage $\iota^{-1}(K_{a,b}) = (a, b)$ is open in $\mathbb{R}$, so $\iota$ is continuous.

*Homotopy equivalence.* We have $\rho \circ \iota = \mathrm{id}_{\mathbb{R}}$. Define $H : I \times \mathbb{R}^{\pm} \to \mathbb{R}^{\pm}$ by $H(t, z) = z$ for $t < 1$ and $H(1, z) = \iota(\rho(z))$. For any basic open set $K_{a,b}$,

$$H^{-1}(K_{a,b}) = ([0, 1) \times K_{a,b}) \cup (I \times \rho^{-1}((a, b))),$$

since $z \in \rho^{-1}((a, b))$ implies $z \in K_{a,b}$. Both sets on the right are open in $I \times \mathbb{R}^{\pm}$, so $H$ is continuous and gives a homotopy from $\mathrm{id}_{\mathbb{R}^{\pm}}$ to $\iota \circ \rho$. Since $\mathbb{R}$ is contractible, so is $\mathbb{R}^{\pm}$. $\blacksquare$

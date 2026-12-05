---
value: true
status: lean
lean: TopologyByExample.KnasterOmegaOnePlusOneBouquet.hasDispersionPoint
---
## Proof

We show that $B(D)$ is connected and that $B(D) \setminus \{a\}$ is totally disconnected, so that $a$ is a dispersion point of $B(D)$.

*Connectedness.* For each $x \in D$, define $\iota_x : K \to B(D)$ by $\iota_x(p) = a$, $\iota_x(b_0) = \beta(x)$, and $\iota_x(z) = \pi(x, z)$ for $z \in K^{\circ}$. By the definition of the topology on $B(D)$, each $\iota_x$ is continuous. Because [the Knaster–Kuratowski fan is connected](../knaster-kuratowski-fan/connected.md), each image $\iota_x(K)$ is connected and contains $a$. Since $D$ is nonempty and $B(D) = \bigcup_{x \in D} \iota_x(K)$, $B(D)$ is connected.

*Total disconnectedness of $B(D) \setminus \{a\}$.* Define $\rho_D : B(D) \setminus \{a\} \to D$ by $\rho_D(\beta(x)) = x$ and $\rho_D(\pi(x, z)) = x$, and define $\rho_K : B(D) \setminus \{a\} \to K \setminus \{p\}$ by $\rho_K(\beta(x)) = b_0$ and $\rho_K(\pi(x, z)) = z$. Both $\rho_D$ and $\rho_K$ are continuous, and the product map $(\rho_D, \rho_K) : B(D) \setminus \{a\} \to D \times (K \setminus \{p\})$ is continuous and injective. Because $D = [0, \omega_1]$ is well-ordered (hence totally disconnected) and [removing the apex from the Knaster–Kuratowski fan leaves a totally disconnected space](../knaster-kuratowski-fan/results/dispersion-point.md), the product $D \times (K \setminus \{p\})$ is totally disconnected, and therefore so is $B(D) \setminus \{a\}$. $\blacksquare$

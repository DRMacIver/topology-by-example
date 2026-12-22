---
name: Strong local homogeneity of countable powers of connected locally Euclidean spaces
kind: transfer
operator: countable-power
clauses:
  - [~arg1.connected, ~arg1.completely-regular, ~arg1.locally-euclidean, result.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.PowerLocallyEuclideanSLH.slh
lean_proof: "TopologyByExample.PowerLocallyEuclideanSLH.slh (ι := ℕ)"
---
## Statement

If $X$ is [connected](../properties/connected.md), [completely regular](../properties/completely-regular.md), and [locally Euclidean](../properties/locally-euclidean.md), then its [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Every Euclidean ball admits a continuous isotopy of self-homeomorphisms supported in the ball, ending at the identity at $t = 1$ and translating the centre to any nearby point at $t = 0$. Lifting these ball isotopies through Euclidean charts in $X$ shows that the isotopy orbits of $X$ are clopen; since $X$ is connected, every pair of points in $X$ is linked by a global isotopy ending at the identity.

Given a basic open neighbourhood $W = \prod_{n \in F} V_n \times \prod_{n \notin F} X$ of $x$ in $X^{\mathbb{N}}$, the finite product $A = X^F$ is completely regular and locally Euclidean, hence strongly locally homogeneous. Choose an open neighbourhood $U \subseteq \prod_{n \in F} V_n$ of $x|_F$ witnessing strong local homogeneity in $A$. Given $a, b \in W$ with $a|_F, b|_F \in U$, first apply a homeomorphism of $A$ supported in $U$ carrying $a|_F$ to $b|_F$, then choose a continuous function $u : A \to [0, 1]$ with $u(b|_F) = 0$ and $u|_{A \setminus U} \equiv 1$, and deform each coordinate $j \notin F$ using an ambient isotopy of $X$ evaluated at time $u(z|_F)$. The composition is a self-homeomorphism of $X^{\mathbb{N}}$ supported in $U \times X^{\mathbb{N} \setminus F} \subseteq W$ carrying $a$ to $b$. $\blacksquare$

---
name: The Babel cube is the Cantor set times the connected cube
status: lean
lean: TopologyByExample.BabelCube.nonempty_homeomorph_cantor_prod
order: 6
---
## Statement

$\mathcal{B}$ is homeomorphic to $2^{\mathbb{N}} \times \mathcal{C}$, where $2^{\mathbb{N}}$ is the
Cantor set and $\mathcal{C}$ is the [connected Babel cube](../../connected-babel-cube/index.md).

## Proof

*Step 1: for every finite T₀ space $F$, $\mathcal{C} \times F \cong \mathcal{C} \times \pi_0(F)$,*
where $\pi_0(F)$ is the finite discrete space of components of $F$. The components
$F_1, \dots, F_k$ of the finite space $F$ are finitely many closed sets, so each is also open, and
$F$ is their disjoint sum. Each $F_j$ is a nonempty connected finite space, T₀ as a subspace of
$F$, so $\mathcal{C} \times F_j \cong \mathcal{C}$ by
[the absorption result for the connected cube](../../connected-babel-cube/results/product-with-finite-spaces.md).
Hence $\mathcal{C} \times F$ is the disjoint sum of $k$ copies of $\mathcal{C}$, which is
$\mathcal{C} \times \pi_0(F)$.

*Step 2.* The product $\mathcal{C}^{\mathcal{F}}$ of countably infinitely many copies of
$\mathcal{C}$ is homeomorphic to $\mathcal{C}$, as is
[$\mathcal{C}^{\mathbb{N}}$](../../connected-babel-cube/results/power.md), and $\mathcal{C}$ is the
product of countably many nonempty finite T₀ spaces, so
[$\mathcal{B} \times \mathcal{C} \cong \mathcal{B}$](product-with-finite-spaces.md).
Every $X \in \mathcal{F}$ is T₀, so Step 1 applies to it. Therefore
$$\mathcal{B} \cong \mathcal{B} \times \mathcal{C}^{\mathcal{F}}
\cong \prod_{X \in \mathcal{F}} (X \times \mathcal{C})
\cong \prod_{X \in \mathcal{F}} (\pi_0(X) \times \mathcal{C})
\cong D \times \mathcal{C}^{\mathcal{F}} \cong D \times \mathcal{C},$$
where $D = \prod_{X \in \mathcal{F}} \pi_0(X)$.

*Step 3: $D$ is a Cantor set.* It is a countable product of finite discrete spaces, so it is
nonempty, compact, metrizable and zero-dimensional. It has no isolated point: a basic open set
restricts only finitely many coordinates, and infinitely many factors $X$ are discrete with at
least two points (discrete spaces are T₀), so that $\pi_0(X)$ has at least two points. By
Brouwer's characterisation of the Cantor set, $D \cong 2^{\mathbb{N}}$. $\blacksquare$

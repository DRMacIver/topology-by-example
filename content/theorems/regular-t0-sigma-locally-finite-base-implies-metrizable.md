---
name: Nagata–Smirnov metrization theorem
kind: implication
hypotheses: [regular, t0, sigma-locally-finite-base]
conclusion: metrizable
status: lean
lean: TopologyByExample.metrizableSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every regular T₀ space with a sigma-locally finite basis is metrizable.
Together with the [converse](metrizable-implies-sigma-locally-finite-base.md),
this characterizes metrizable spaces among regular T₀ spaces.

## Proof

Write the basis as $\bigcup_n\mathcal B_n$, with each family locally
finite. The space is [normal](regular-sigma-locally-finite-base-implies-normal.md).
For $U\in\mathcal B_n$, put
$$K_m(U)=\overline{\bigcup\{V\in\mathcal B_m:\overline V\subseteq U\}}.$$
Local finiteness gives $K_m(U)\subseteq U$. Urysohn's lemma gives a
continuous $f_{n,m,U}:X\to[0,1]$ equal to $1$ on $K_m(U)$ and $0$
outside $U$.

For each pair $(n,m)$, map $x$ to the bounded function
$$F_{n,m}(x):\mathcal B_n\to\mathbb R,\qquad
F_{n,m}(x)(U)=f_{n,m,U}(x).$$
Equip these bounded-function spaces with the supremum metric.
Each $F_{n,m}$ is continuous. Near a fixed point only finitely many
members of $\mathcal B_n$ meet a suitable neighbourhood. All other
coordinate functions vanish throughout that neighbourhood, so continuity
of the finitely many remaining functions gives continuity in the supremum
metric.

The countable product $F=(F_{n,m})$ is continuous and induces the original
topology. To see this, take $x\in U\in\mathcal B_n$. Regularity supplies
$x\in V\in\mathcal B_m$ with $\overline V\subseteq U$. Then
$x\in K_m(U)$, so $f_{n,m,U}(x)=1$, whereas this function vanishes outside
$U$. A sufficiently small neighbourhood of $F(x)$ therefore has inverse
image inside $U$.

The T₀ property makes an inducing map into a Hausdorff space injective.
Thus $F$ is an embedding into a countable product of metric spaces,
which is metrizable. Pulling back a compatible metric finishes the proof.
$\blacksquare$

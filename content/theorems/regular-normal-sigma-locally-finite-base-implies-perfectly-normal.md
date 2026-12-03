---
name: Regular normal spaces with a σ-locally finite base are perfectly normal
kind: implication
hypotheses: [regular, normal, sigma-locally-finite-base]
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [regular](../properties/regular.md), [normal](../properties/normal.md)
space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md)
is [perfectly normal](../properties/perfectly-normal.md).

## Proof

Write the $\sigma$-locally finite base as $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$,
where each family $\mathcal{B}_n$ is locally finite. Let $F \subseteq X$ be
closed. For each $n \in \mathbb{N}$, put
$$
K_n = \bigcup \{\overline{B} : B \in \mathcal{B}_n,\ \overline{B} \cap F = \emptyset\}.
$$
Because the family of closures $\{\overline{B} : B \in \mathcal{B}_n\}$ is
locally finite, the union $K_n$ is closed in $X$, and by construction
$K_n \cap F = \emptyset$.

For any $x \in X \setminus F$, regularity yields an open neighbourhood $U$ of
$x$ with $\overline{U} \cap F = \emptyset$. Choose a basic open set
$B \in \mathcal{B}_n$ with $x \in B \subseteq U$; then
$\overline{B} \cap F = \emptyset$, so $x \in B \subseteq K_n$. Hence
$X \setminus F = \bigcup_{n \in \mathbb{N}} K_n$, so
$F = \bigcap_{n \in \mathbb{N}} (X \setminus K_n)$ is a $G_\delta$ set. Since
$X$ is normal and every closed subset of $X$ is a $G_\delta$ set, $X$ is
[perfectly normal](perfectly-normal-iff-normal-closed-g-delta.md).
$\blacksquare$

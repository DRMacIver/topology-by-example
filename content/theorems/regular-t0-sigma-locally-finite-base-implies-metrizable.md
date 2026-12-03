---
name: Nagata–Smirnov metrization theorem
kind: implication
hypotheses: [regular, t0, sigma-locally-finite-base]
conclusion: metrizable
status: lean
lean: TopologyByExample.metrizableSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [regular](../properties/regular.md) [T₀](../properties/t0.md) space with
a [σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[metrizable](../properties/metrizable.md).

## Proof

Write the base as $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$, where each family
$\mathcal{B}_n$ is locally finite. The space $X$ is
[normal](regular-sigma-locally-finite-base-implies-normal.md). For each
$n, m \in \mathbb{N}$ and each $U \in \mathcal{B}_n$, put
$$
K_m(U) = \overline{\bigcup \{V \in \mathcal{B}_m : \overline{V} \subseteq U\}}.
$$
Because $\mathcal{B}_m$ is locally finite, the closure of this union equals the
union of the closures $\overline{V}$, so $K_m(U) \subseteq U$. Since $K_m(U)$
and $X \setminus U$ are disjoint closed subsets of the normal space $X$,
[Urysohn's lemma](urysohns-lemma.md) yields a continuous function
$f_{n,m,U} : X \to I$ equal to $1$ on $K_m(U)$ and $0$ on $X \setminus U$.

For each pair $(n, m) \in \mathbb{N} \times \mathbb{N}$, let
$\ell^\infty(\mathcal{B}_n)$ be the space of bounded real-valued functions on
$\mathcal{B}_n$ with the supremum metric, and define
$F_{n,m} : X \to \ell^\infty(\mathcal{B}_n)$ by
$$
F_{n,m}(x)(U) = f_{n,m,U}(x) \qquad (U \in \mathcal{B}_n).
$$
Each $F_{n,m}$ is continuous: given $x \in X$, local finiteness of
$\mathcal{B}_n$ provides an open neighbourhood $W$ of $x$ meeting only finitely
many sets $U \in \mathcal{B}_n$; for every other $U \in \mathcal{B}_n$ we have
$f_{n,m,U} = 0$ throughout $W$, so on $W$ the supremum distance reduces to the
maximum over finitely many continuous functions.

Combine the maps into the continuous product map
$F = (F_{n,m})_{n,m \in \mathbb{N}} : X \to \prod_{n,m \in \mathbb{N}} \ell^\infty(\mathcal{B}_n)$.
We show that $F$ induces the topology of $X$. Given $x \in X$ and a basic open
neighbourhood $U \in \mathcal{B}_n$ of $x$, regularity gives $m \in \mathbb{N}$
and $V \in \mathcal{B}_m$ with $x \in V \subseteq \overline{V} \subseteq U$.
Then $x \in K_m(U)$, so $f_{n,m,U}(x) = 1$, while $f_{n,m,U}$ vanishes outside
$U$. Hence every point $z \in X$ with $\|F_{n,m}(z) - F_{n,m}(x)\|_\infty < 1$
satisfies $f_{n,m,U}(z) > 0$ and therefore lies in $U$. Thus the preimages of
open sets in the product contain a neighbourhood base at every point of $X$.

Because $X$ is T₀ and $F$ induces the topology of $X$, $F$ is injective: if
$F(x) = F(y)$, then $x$ and $y$ belong to the same open subsets of $X$, so
$x = y$. Thus $F$ is an embedding of $X$ into a countable product of metric
spaces, which is metrizable, so $X$ is metrizable. $\blacksquare$

Together with the [converse](metrizable-implies-sigma-locally-finite-base.md),
this characterises metrizable spaces among regular T₀ spaces.

---
name: Compact open sets are finite discrete products of the cube
status: lean
lean: TopologyByExample.BabelCubeRefinement.connectedBabelCube_exists_fin_homeomorph_of_isCompact_isOpen
order: 18
---
## Statement

Every nonempty compact open subset of $\mathcal{C}$ is homeomorphic to $D_n \times \mathcal{C}$ for
some positive integer $n$, where $D_n$ is the discrete space of $n$ points. In particular, every
nonempty connected compact open subset of $\mathcal{C}$ is homeomorphic to $\mathcal{C}$.

## Proof

Let $K \subseteq \mathcal{C}$ be nonempty, compact, and open. Each point of $K$ has a basic open
neighbourhood inside $K$ that restricts only finitely many coordinates, and compactness selects a
finite subcover. Hence there is a finite set $E \subseteq \mathcal{K}$ of coordinates such that
membership in $K$ depends only on the coordinates in $E$: writing $A \subseteq \prod_{X \in E} X$
for the projection of $K$ to the coordinates in $E$, we have
$$K \cong A \times \prod_{X \in \mathcal{K} \setminus E} X.$$
As in the proof that [every point has a base of open copies](open-copies.md), the tail product
$\prod_{X \in \mathcal{K} \setminus E} X$ is homeomorphic to $\mathcal{C}$, so
$K \cong A \times \mathcal{C}$.

The set $A$ is a nonempty finite T₀ space, so its connected components $C_1, \dots, C_n$ ($n \ge 1$)
are nonempty connected finite T₀ spaces forming a finite clopen partition of $A$. Therefore
$$K \cong A \times \mathcal{C} \cong \bigsqcup_{i=1}^n (C_i \times \mathcal{C}).$$
Since $\mathcal{C}$ [absorbs every connected finite T₀ factor](product-with-finite-spaces.md), each
summand $C_i \times \mathcal{C}$ is homeomorphic to $\mathcal{C}$, giving
$K \cong D_n \times \mathcal{C}$.

When $K$ is connected, $A$ is connected, so $n = 1$ and $K \cong \mathcal{C}$. $\blacksquare$

Unlike the [Babel cube](../../babel-cube/results/compact-open-sets.md), the connected Babel cube
does contain nonempty compact open subsets that are not homeomorphic to it. Taking the three-point
connected T₀ space $V = \{0, 1, 2\}$ with open sets $\emptyset$, $\{1\}$, $\{2\}$, $\{1, 2\}$, and
$V$, the preimage of $\{1, 2\}$ under projection to a factor homeomorphic to $V$ is a nonempty
compact open subset with two connected components, hence homeomorphic to $D_2 \times \mathcal{C}$
and not to $\mathcal{C}$.

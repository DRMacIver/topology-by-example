---
name: Nonempty compact open sets are copies of the cube
status: lean
lean: TopologyByExample.BabelCube.nonempty_homeomorph_of_isCompact_isOpen
order: 5
---
## Statement

Every nonempty compact open subset of $\mathcal{B}$ is homeomorphic to $\mathcal{B}$.

## Proof

Let $K$ be a nonempty compact open set. Each point of $K$ has a basic open neighbourhood inside
$K$ that restricts only finitely many coordinates, and finitely many of these cover $K$. So there
is a finite set $E \subseteq \mathcal{F}$ such that membership of $K$ depends only on the
coordinates in $E$: $K = \{y : (y_X)_{X \in E} \in A\}$ for a nonempty set
$A \subseteq \prod_{X \in E} X$. Then $K$ is homeomorphic to $A \times \prod_{X \notin E} X$, and,
as in the proof that [every point has a base of open copies](open-copies.md), this is
homeomorphic to $\mathcal{B}$, since $A$, as a subspace of a product of T₀ spaces, is a nonempty
finite T₀ space. $\blacksquare$

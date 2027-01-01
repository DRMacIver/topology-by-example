---
name: Convergent play and locally closed points in Scott spaces with a compact open basis
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.iff_compactOpenBasis
concerns:
  properties: [convergently-strongly-choquet, compact-open-basis, scott, d-space, first-countable, t-d]
---
## Statement

Let $X$ be a [$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) and a
[basis of compact open sets](../properties/compact-open-basis.md).
Then $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
if and only if each point whose singleton is locally closed has a countable
neighbourhood base in $X$.

## Proof

*From a strategy to local bases.* Suppose $\{x\}=U\cap F$ with $U$
open and $F$ closed. Against a convergent strategy, keep marking $x$,
first in $U$ and then in each reply. The moves form a neighbourhood
base at some $y\in U$. Every neighbourhood of $y$ contains $x$, so
$y\in\overline{\{x\}}\subseteq F$. Thus $y=x$, as required. This
direction holds in every space.

*From local bases to a strategy.* The space is
[sober](compact-open-basis-scott-d-space-implies-sober.md). Given
$x$ in an open set $U$, choose a compact open $K$ with $x\in K\subseteq U$.
By the [description of compact Scott opens](compact-open-basis-scott-d-space-implies-sober.md),
$K$ has only finitely many minimal points in the
[specialisation order](../glossary/specialisation-preorder.md),
and every point of $K$ lies above one of them. Each such minimal
point $c$ satisfies $\{c\}=K\cap\overline{\{c\}}$, so it has a
countable neighbourhood base by hypothesis. Apply the
[countable approximation criterion](convergent-choquet-countable-approximation.md)
with $C$ the set of these minimal points. $\blacksquare$

---
name: 'Normal extremally disconnected door spaces with an abelian homeomorphism group'
kind: implication
hypotheses: [door, normal, extremally-disconnected, abelian-homeomorphism-group, ~t1]
conclusion: ~nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.DoorSpace.exists_trivial_stabilizer
---
## Statement

Let $X$ be a [normal](../properties/normal.md) [extremally disconnected](../properties/extremally-disconnected.md) [door space](../properties/door.md) with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md). If $X$ is not [T₁](../properties/t1.md), then some point of $X$ is fixed by no homeomorphism other than the identity, so $X$ does
not have [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

The space $X$ [is finite](door-abelian-homeo-implies-finite.md). Since it is not T₁, there are points $a \neq b$ with
$b \in \overline{\{a\}}$. Then $\{a\}$ is not closed and $\{b\}$ is not open, so $\{a\}$ is open and $\{b\}$ is closed.

*The only point whose singleton is not closed is $a$.* Suppose that $x \neq a$ and that $\{x\}$ is not closed. Choose
$y \neq x$ in $\overline{\{x\}}$. By the [theorem on specialisations](door-specialisations.md), $y = b$. The set
$\overline{\{a\}}$ is open by extremal disconnectedness and contains $b$, so it contains $x$. The theorem on specialisations,
applied to the pairs $(a, x)$ and $(x, b)$, gives $a = x$ or $x = b$. The first is excluded by assumption and the
second by $y \neq x$.

*The only point whose singleton is not open is $b$.* Suppose that $x \neq b$ and that $\{x\}$ is not open. Then $\{x\}$
is closed. The smallest open neighbourhood of $x$ contains a point $y \neq x$, and $x \in \overline{\{y\}}$. By the theorem
on specialisations, $y = a$. So every open set that contains $x$ or $b$ contains $a$, and the disjoint closed sets
$\{x\}$ and $\{b\}$ have no disjoint neighbourhoods. This contradicts normality.

So every homeomorphism fixes $a$ and $b$, and the other points are isolated with closed singletons. There are
[at most two of them](door-abelian-homeo-kinds.md). If there are none, then the identity is the only homeomorphism of $X$. Otherwise,
let $x$ be one of them. A homeomorphism that fixes $x$ also fixes the other one, if there is one, and so is the
identity. $\blacksquare$

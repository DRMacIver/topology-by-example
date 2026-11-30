---
name: A topology on the plane finer than the Euclidean one, in which horizontal and vertical lines are continuous, is Baire
kind: general
status: lean
lean: TopologyByExample.baireSpace_of_continuous_horizontal_vertical
concerns:
  properties: [baire]
---
## Statement

Let $X$ be a space and $e \colon \mathbb{R}^2 \to X$ a bijection such that $e^{-1}$ is continuous
from $X$ to the Euclidean plane, and such that for all $a, b \in \mathbb{R}$ the maps
$x \mapsto e(x, b)$ and $y \mapsto e(a, y)$ from $\mathbb{R}$ to $X$ are continuous. Then $X$ is a
[Baire space](../properties/baire.md).

## Proof

Identify $X$ with $\mathbb{R}^2$ through $e$. Its topology is then finer than the Euclidean one,
and every horizontal and every vertical line meets each closed set of $X$ in a set closed in the
line. Let $F_0, F_1, \dots$ be closed sets with empty interiors, and suppose that the interior $U$ of
their union is nonempty; pick $(a, b) \in U$.

Since $y \mapsto (a, y)$ is continuous and $U$ is open, $U$ contains $\{a\} \times I$ for an open
interval $I$ about $b$. For $y \in I$ the set $O_y = \{x : (x, y) \in U\}$ is open in $\mathbb{R}$,
contains $a$, and is covered by the closed sets $\{x : (x, y) \in F_n\}$. By the Baire category
theorem for $\mathbb{R}$ (applied to these sets together with the complement of $O_y$), one of them
contains a nonempty open subset of $O_y$, hence an interval $(q_1, q_2)$ with rational ends. So to
each $y \in I$ we may attach $n(y)$ and rationals $q_1(y) < q_2(y)$ with
$(q_1(y), q_2(y)) \times \{y\} \subseteq F_{n(y)}$.

There are countably many triples $(n, q_1, q_2)$, and the sets $Y$ of points $y \in I$ with a given
triple cover $I$. By the Baire category theorem again, the closure of one of them, $Y$ with triple
$(n, q_1, q_2)$, contains a nonempty open set $G$. For $x \in (q_1, q_2)$, the set
$\{y : (x, y) \in F_n\}$ is closed and contains $Y$, so it contains $G$. Hence
$(q_1, q_2) \times G \subseteq F_n$. This set is open in the Euclidean plane, hence in $X$, and
nonempty, contradicting the assumption that $F_n$ has empty interior. $\blacksquare$

The finest topology satisfying the hypotheses is the one in which a set is open when it meets every
horizontal and every vertical line in an open set.

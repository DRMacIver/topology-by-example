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
line. We use the [equivalent form](../properties/baire.md) of the Baire property: no nonempty open
set is a countable union of nowhere dense sets. A nowhere dense set lies in its closure, which is a
closed set with empty interior, so it suffices to show that a countable union of closed sets with
empty interiors has empty interior. Let $F_n$, $n \in \mathbb{N}$, be closed sets with empty
interiors (a finite family is padded with empty sets), and suppose that the interior $U$ of their
union is nonempty; pick $(a, b) \in U$. The real line is a Baire space, since
[completely metrizable spaces are Baire spaces](completely-metrizable-implies-baire.md).

Since $y \mapsto (a, y)$ is continuous and $U$ is open, $U$ contains $\{a\} \times I$ for an open
interval $I$ about $b$. For $y \in I$ the set $O_y = \{x : (x, y) \in U\}$ is open in $\mathbb{R}$,
contains $a$, and is covered by the closed sets $C_n = \{x : (x, y) \in F_n\}$. Some $C_n$ contains
a nonempty open subset of $O_y$. Otherwise each $C_n \cap O_y$ is nowhere dense in $\mathbb{R}$: a
nonempty open set inside its closure lies in $C_n$ and in $\overline{O_y}$, so it meets $O_y$, and
its intersection with $O_y$ is a nonempty open subset of $O_y$ inside $C_n$. Then the nonempty open
set $O_y$ would be the countable union of the nowhere dense sets $C_n \cap O_y$, which the Baire
property of $\mathbb{R}$ forbids. A nonempty open subset of $O_y$ inside $C_n$ contains an interval
$(q_1, q_2)$ with rational ends. So to each $y \in I$ we may attach $n(y)$ and rationals
$q_1(y) < q_2(y)$ with $(q_1(y), q_2(y)) \times \{y\} \subseteq F_{n(y)}$.

There are countably many triples $(n, q_1, q_2)$, and the sets of points $y \in I$ with a given
triple cover $I$. Their closures are closed sets covering the nonempty open set $I$, so, by the Baire
property of $\mathbb{R}$ again, the closure of one of them, $Y$ with triple $(n, q_1, q_2)$, has
nonempty interior; let $G$ be a nonempty open set inside $\overline{Y}$. For $x \in (q_1, q_2)$, the
set $\{y : (x, y) \in F_n\}$ is closed and contains $Y$, so it contains $G$. Hence
$(q_1, q_2) \times G \subseteq F_n$. This set is open in the Euclidean plane, hence in $X$, and
nonempty, contradicting the assumption that $F_n$ has empty interior. $\blacksquare$

With $e$ the identity, the theorem applies to the topology on $\mathbb{R}^2$ in which a set is open
when it meets every horizontal and every vertical line in a set open in that line: it is finer than
the Euclidean topology, and the horizontal and vertical lines are continuous into it. It is the
finest topology satisfying the hypotheses, since in a topology for which these lines are continuous
an open set meets each of them in an open set.

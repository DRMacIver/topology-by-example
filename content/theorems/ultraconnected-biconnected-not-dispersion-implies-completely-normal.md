---
name: Ultraconnected biconnected spaces without a dispersion point are completely normal
kind: implication
hypotheses: [ultraconnected, biconnected, ~has-dispersion-point]
conclusion: completely-normal
status: lean
lean: TopologyByExample.completelyNormalSpace_of_ultraconnected_biconnected_not_dispersion
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md),
[biconnected](../properties/biconnected.md) space that
[has no dispersion point](../properties/has-dispersion-point.md) is
[completely normal](../properties/completely-normal.md).

## Proof

Let $X$ be an ultraconnected, biconnected space with no dispersion point. If $X$ is not
[T₀](../properties/t0.md), then $X$ is
[completely normal](biconnected-not-t0-implies-completely-normal.md). Assume therefore
that $X$ is T₀, and let $S, T \subseteq X$ be separated sets, meaning
$\overline{S} \cap T = S \cap \overline{T} = \emptyset$. If $S = \emptyset$ or
$T = \emptyset$, then $\emptyset$ and $X$ give disjoint open neighbourhoods of $S$ and
$T$.

Suppose for contradiction that both $S$ and $T$ are nonempty, and choose $x \in S$ and
$y \in T$. Since $X$ is nonempty, T₀, ultraconnected, biconnected and has no dispersion
point, $X$ has at most three points (as shown in the proof that such spaces are
[finite](ultraconnected-biconnected-not-dispersion-implies-finite.md)). By
ultraconnectedness, choose $z \in \overline{\{x\}} \cap \overline{\{y\}}$. Since
$x \in S$ and $y \in T$ are in separated sets, $x \ne y$, $z \notin S$ and $z \notin T$,
so $x, y, z$ are three distinct points and therefore $X = \{x, y, z\}$. Moreover
$x \notin \overline{\{y\}}$ and $y \notin \overline{\{x\}}$, so the open sets
$X \setminus \overline{\{y\}}$ and $X \setminus \overline{\{x\}}$ separate $x$ and $y$
in $X \setminus \{z\} = \{x, y\}$. Thus $X \setminus \{z\}$ is totally disconnected,
making $z$ a dispersion point of $X$, a contradiction.

Hence at least one of $S$ and $T$ is empty, and $X$ is completely normal. $\blacksquare$

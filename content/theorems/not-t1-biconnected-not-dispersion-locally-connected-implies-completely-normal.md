---
name: Non-T₁ biconnected locally connected spaces without a dispersion point are completely normal
kind: implication
hypotheses: [~t1, biconnected, ~has-dispersion-point, locally-connected]
conclusion: completely-normal
status: lean
lean: TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion_locallyConnected
---
## Statement

Every non-[T₁](../properties/t1.md), [biconnected](../properties/biconnected.md),
[locally connected](../properties/locally-connected.md) space that
[has no dispersion point](../properties/has-dispersion-point.md) is
[completely normal](../properties/completely-normal.md).

## Proof

Let $X$ be a non-T₁, biconnected, locally connected space without a dispersion point. As shown in
the proof that such spaces are
[finite](not-t1-biconnected-not-dispersion-locally-connected-implies-finite.md), $X$ has at most
three points.

Let $A, B \subseteq X$ be separated sets ($\overline{A} \cap B = A \cap \overline{B} = \emptyset$).
If either set is empty, then $\emptyset$ and $X$ separate them by disjoint open neighbourhoods.
Suppose for contradiction that there exist $x \in A$ and $y \in B$. Then $x \ne y$,
$y \notin \overline{\{x\}}$ and $x \notin \overline{\{y\}}$, so the open sets
$X \setminus \overline{\{y\}}$ and $X \setminus \overline{\{x\}}$ separate $x$ and $y$ in
$\{x, y\}$, making $\{x, y\}$ totally disconnected. Because $|X| \le 3$, the complement
$X \setminus \{x, y\}$ has at most one point: if it consists of a single point $z$, then
$X \setminus \{z\} = \{x, y\}$ is totally disconnected and $z$ is a dispersion point; if it is
empty, then $X \setminus \{x\} = \{y\}$ is totally disconnected and $x$ is a dispersion point.
Either case contradicts that $X$ has no dispersion point. Hence at least one of $A, B$ is empty,
and $X$ is completely normal. $\blacksquare$

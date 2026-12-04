---
name: Dispersion-free biconnected scattered spaces are finite
kind: implication
hypotheses: [biconnected, ~has-dispersion-point, scattered]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace
---
## Statement

Every [biconnected](../properties/biconnected.md), [scattered](../properties/scattered.md) space with no [dispersion point](../properties/has-dispersion-point.md) is [finite](../properties/finite.md).

## Proof

Let $X$ be a biconnected, scattered space with no dispersion point. If $X$ has at most one point, it is finite; assume that $X$ has at least two points.

Because $X$ is scattered and nonempty, it has an isolated point $x_0$. Since $X$ is connected and nontrivial, $\{x_0\}$ is not closed, so $\overline{\{x_0\}} \setminus \{x_0\}$ is nonempty. If $\overline{\{x_0\}} = \{x_0, p\}$ for a single point $p \ne x_0$, then $p$ would be a dispersion point of $X$: any connected subset $B \subseteq X \setminus \{p\}$ with at least two points cannot contain $x_0$ (for $\{x_0\}$ would be clopen in $B$) and cannot miss $x_0$ (for $B$ and the connected pair $\{x_0, p\}$ would be disjoint, contradicting biconnectedness). Hence $\overline{\{x_0\}} \setminus \{x_0\}$ contains at least two distinct points $p_1, p_2$.

Moreover, $x_0$ is the unique isolated point of $X$: if $\{y\}$ were open with $y \ne x_0$, then picking $q \in \overline{\{y\}} \setminus \{y\}$ gives $q \ne x_0$ and $p_1, p_2 \ne y$, so choosing $p \in \{p_1, p_2\} \setminus \{q\}$ produces disjoint two-point connected sets $\{x_0, p\}$ and $\{y, q\}$, contradicting biconnectedness.

Since $x_0$ is not a dispersion point, $X \setminus \{x_0\}$ contains a connected subset $A$ with at least two points. Because $X$ is scattered, $A$ has an isolated point $a_0$; since $A$ is connected with at least two points, $\{a_0\}$ is not closed in $A$, giving $a_1 \in A \cap \overline{\{a_0\}}$ with $a_1 \ne a_0$. Then $\{a_0, a_1\}$ is a two-point connected subset of $X \setminus \{x_0\}$. For every $p \in \overline{\{x_0\}} \setminus \{x_0\}$, the connected pair $\{x_0, p\}$ must meet $\{a_0, a_1\}$ by biconnectedness, so $p \in \{a_0, a_1\}$. Thus $\overline{\{x_0\}} \subseteq \{x_0, a_0, a_1\}$.

Finally, if $S = X \setminus \overline{\{x_0\}}$ were nonempty, scatteredness would supply an isolated point $z \in S$; because $S$ is open in $X$, $\{z\}$ would be open in $X$ with $z \ne x_0$, contradicting uniqueness of $x_0$. Therefore $X = \overline{\{x_0\}} \subseteq \{x_0, a_0, a_1\}$ has at most three points and is finite. $\blacksquare$

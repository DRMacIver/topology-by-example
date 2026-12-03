---
name: Ultraconnected biconnected spaces without a dispersion point are finite
kind: implication
hypotheses: [ultraconnected, biconnected, ~has-dispersion-point]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_ultraconnected_biconnected_not_dispersion
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md),
[biconnected](../properties/biconnected.md) space that
[has no dispersion point](../properties/has-dispersion-point.md) is
[finite](../properties/finite.md).

## Proof

Let $X$ be an ultraconnected, biconnected space with no dispersion point. If $X$ is
empty, it is finite. If $X$ is not [T₀](../properties/t0.md), then $X$ is
[finite](biconnected-not-t0-implies-finite.md). Assume therefore that $X$ is nonempty
and T₀. We show that $X$ has at most three points; suppose for contradiction that $X$
has at least four points.

Define $x \preceq y$ to mean $y \in \overline{\{x\}}$. Because $X$ is T₀, $\preceq$ is
a partial order, and because $X$ is ultraconnected, any two points have a common upper
bound under $\preceq$.

*Case 1: there is a point $p \in X$ with $x \preceq p$ for every $x \in X$.* Every
subset $S \subseteq X$ containing $p$ is connected, since every nonempty set open in $S$
and containing $p$ meets every point of $S$. Write $Y = X \setminus \{p\}$. Because $p$
is not a dispersion point, $Y$ is not totally disconnected, so $Y$ contains a connected
subset $C$ with at least two points. The complement $X \setminus C$ contains $p$, so it
is connected; biconnectedness forces $X \setminus C = \{p\}$, hence $C = Y$. The same
argument shows that $Y$ has no proper connected subset with at least two points. Since
$|X| \ge 4$, we have $|Y| \ge 3$. Choose $q \in Y$. Then $Y \setminus \{q\}$ has at
least two points and is therefore not connected, so $Y \setminus \{q\} = U \cup V$ for
disjoint nonempty subsets $U, V$ that are clopen in $Y \setminus \{q\}$. We show that
$U \cup \{q\}$ is connected. Suppose $U \cup \{q\} \subseteq A \cup B$ with $A, B$ open
in $X$, $q \in A$, $(U \cup \{q\}) \cap B \ne \emptyset$, and
$(U \cup \{q\}) \cap A \cap B = \emptyset$. Then $F = U \cap B$ satisfies
$\overline{F} \cap Y \subseteq F$, so $W_1 = B \setminus \overline{V}$ and
$W_2 = X \setminus \overline{F}$ are open sets covering $Y$ and each meeting $Y$ (since
$F \subseteq W_1$ and $q \in W_2$). Because $Y$ is connected, there is
$w \in Y \cap W_1 \cap W_2$, giving $w \in V$ and contradicting $w \notin \overline{V}$.
Thus $U \cup \{q\}$ is a proper connected subset of $Y$ with at least two points, a
contradiction.

*Case 2: no point $p$ satisfies $x \preceq p$ for all $x \in X$.* For every $x \in X$,
choose $y \in X$ with $x \notin \overline{\{y\}}$ and $z \in \overline{\{x\}} \cap \overline{\{y\}}$;
then $z \ne x$ and $x \preceq z$. Fix $a_0 \in X$ and choose $a_1 \ne a_0$ with
$a_0 \preceq a_1$. Then $A = \{a_0, a_1\}$ is connected with two points, and
$B = X \setminus A$ has at least two points because $|X| \ge 4$. For any $u, v \in B$,
choose an upper bound $w$ of $u, v, a_1$ and a point $z \ne w$ with $w \preceq z$. By
antisymmetry of $\preceq$, $z \notin \{a_0, a_1\}$, so $z \in B \cap \overline{\{u\}} \cap \overline{\{v\}}$.
Thus $B$ is connected, and $X = A \cup B$ contradicts biconnectedness.

Hence $X$ has at most three points and is therefore finite. $\blacksquare$

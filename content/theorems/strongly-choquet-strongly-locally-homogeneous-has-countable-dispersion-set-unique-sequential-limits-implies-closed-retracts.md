---
name: Strongly Choquet strongly locally homogeneous spaces with a countable dispersion set and unique sequential limits have closed retracts
kind: implication
hypotheses:
  - strongly-choquet
  - strongly-locally-homogeneous
  - has-countable-dispersion-set
  - unique-sequential-limits
conclusion: closed-retracts
status: lean
lean: TopologyByExample.closedRetracts_of_stronglyChoquet_slh_countableDispersionSet_usl
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md), [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) and [unique sequential limits](../properties/unique-sequential-limits.md) has [closed retracts](../properties/closed-retracts.md).

## Proof

Because [Hausdorff spaces have closed retracts](t2-implies-closed-retracts.md), it suffices to show that $X$ is Hausdorff. Suppose for a contradiction that there exist distinct points $x, y \in X$ with no disjoint open neighbourhoods.

Since $X$ has unique sequential limits, $X$ is T₁ and therefore R₀. Together with strong local homogeneity, the set $C$ of all points $z \in X$ that cannot be separated from $x$ by disjoint open neighbourhoods equals the connected component of $x$, is clopen in $X$, and is hyperconnected (any two nonempty open sets meeting $C$ intersect inside $C$). In particular, both $x$ and $y$ lie in $C$.

Because $X$ is [strongly Choquet](strongly-choquet-implies-baire.md), it is a Baire space. For every $s \in X$, the open set $O_s = (X \setminus \{s\}) \cup (X \setminus C)$ is dense in $X$: if a nonempty open set $U$ meets $C$, pick $p \in C \setminus \{s\}$ (possible since $x, y \in C$ are distinct); then $X \setminus \{s\}$ is an open set meeting $C$, so by hyperconnectedness $U \cap C \cap (X \setminus \{s\})$ is nonempty. By the Baire property, for any countable set $S \subseteq X$ and any open set $W$ meeting $C$, the intersection $W \cap \bigcap_{s \in S} O_s = (C \cap W) \setminus S$ is nonempty.

Let $D \subseteq X$ be a countable dispersion set, so $X \setminus D$ is totally disconnected. Then $C \setminus D$ is hyperconnected: given open sets $U, V$ both meeting $C \setminus D$, hyperconnectedness of $C$ makes $U \cap V$ an open set meeting $C$, and applying the Baire conclusion to $D$ yields a point in $(C \cap U \cap V) \setminus D$. Hence $C \setminus D$ is connected, and being a subset of the totally disconnected set $X \setminus D$, it must be a subsingleton. Yet applying the Baire conclusion to $D$ produces a point $a \in C \setminus D$, and applying it again to $D \cup \{a\}$ produces a distinct point $b \in C \setminus (D \cup \{a\})$, a contradiction. $\blacksquare$

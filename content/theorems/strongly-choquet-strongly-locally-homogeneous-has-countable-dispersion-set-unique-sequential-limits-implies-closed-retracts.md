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

Since $X$ has unique sequential limits, it is
[$T_1$](unique-sequential-limits-implies-t1.md) and hence $R_0$. In particular
$x$ and $y$ are topologically distinguishable. By
[strong local homogeneity](strong-local-separation-component.md), the points
that have no disjoint open neighbourhoods with $x$ form a clopen hyperconnected
component $C$ containing both $x$ and $y$.

For each $s\in X$, the open set
$O_s=(X\setminus\{s\})\cup(X\setminus C)$ is dense in $X$. Indeed, it contains
the complement of $C$, and its trace on $C$ is a nonempty open set, hence dense
in $C$ by hyperconnectedness. As $X$ is strongly Choquet, it is
[Baire](strongly-choquet-implies-baire.md). For every countable $S\subseteq X$
and open $W$ meeting $C$, apply the Baire property to the nonempty open set
$C\cap W$ to get
$$
(C\cap W)\setminus S=(C\cap W)\cap\bigcap_{s\in S}O_s\ne\varnothing.
$$

Let $D \subseteq X$ be a countable dispersion set, so $X \setminus D$ is totally disconnected. Then $C \setminus D$ is hyperconnected: given open sets $U, V$ both meeting $C \setminus D$, hyperconnectedness of $C$ makes $U \cap V$ an open set meeting $C$, and applying the Baire conclusion to $D$ yields a point in $(C \cap U \cap V) \setminus D$. Hence $C \setminus D$ is connected, and being a subset of the totally disconnected set $X \setminus D$, it must be a subsingleton. Yet applying the Baire conclusion to $D$ produces a point $a \in C \setminus D$, and applying it again to $D \cup \{a\}$ produces a distinct point $b \in C \setminus (D \cup \{a\})$, a contradiction. $\blacksquare$

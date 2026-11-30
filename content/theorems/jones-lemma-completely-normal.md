---
name: Jones's lemma for completely normal spaces
kind: general
status: lean
lean: TopologyByExample.two_pow_mk_le_two_pow_mk_dense_of_completelyNormalSpace
concerns:
  properties: [completely-normal]
references:
  - {source: willard, locator: "15.2", note: "Jones's lemma for normal spaces and closed discrete sets"}
---
## Statement

Let $X$ be a [completely normal](../properties/completely-normal.md) space, let
$S \subseteq X$ be a set that is discrete as a subspace, and let $E \subseteq X$
be dense. Then $2^{|S|} \le 2^{|E|}$.

Unlike in the theorem that
[a separable space with a closed discrete set of cardinality at least the continuum is not normal](jones-lemma.md),
the set $S$ need not be closed.

## Proof

*Subsets of $S$ are separated from their complements in $S$.* Let $T \subseteq S$
and $s \in S \cap \overline{T}$. Since $S$ is discrete, $s$ has an open
neighbourhood $O$ in $X$ with $O \cap S = \{s\}$. As $s \in \overline{T}$, the set
$O$ meets $T \subseteq S$, so $s \in T$. Hence $\overline{T} \cap S \subseteq T$,
and so $\overline{T} \cap (S \setminus T) = \emptyset$. Applying this to
$S \setminus T$ gives $T \cap \overline{S \setminus T} = \emptyset$. So $T$ and
$S \setminus T$ are separated.

For each $T \subseteq S$ choose disjoint open sets $U_T \supseteq T$ and
$V_T \supseteq S \setminus T$. We show that $T \mapsto U_T \cap E$ is injective on
the subsets of $S$, which gives $2^{|S|} \le 2^{|E|}$. Let $T \ne T'$; exchanging
the roles of $T$ and $T'$ we may assume that some $s \in T$ is not in $T'$. Then
$s \in U_T \cap V_{T'}$, a nonempty open set, so it contains a point $e \in E$.
Now $e \in U_T$, and $e \notin U_{T'}$ since $e \in V_{T'}$. So
$U_T \cap E \ne U_{T'} \cap E$. $\blacksquare$

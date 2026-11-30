---
name: A Baire space that is not of second category has at most one point
kind: implication
hypotheses: [baire, ~second-category]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_baireSpace_of_isMeagre_univ
lean_proof: TopologyByExample.subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp h2)
---
## Statement

Every [Baire space](../properties/baire.md) that is not
[of second category](../properties/second-category.md) has
[at most one point](../properties/subsingleton.md). In fact such a space is empty.

## Proof

We show that such a space $X$ is empty. Suppose that $X$ is a Baire space and
the union of nowhere dense sets $N_0, N_1, \dots$. Each set
$G_n = X \setminus \overline{N_n}$ is open, and dense: a nonempty open set
disjoint from $G_n$ would lie in $\overline{N_n}$, which has empty interior.
Since $X$ is a Baire space, $\bigcap_n G_n$ is dense. But
$\bigcap_n G_n = X \setminus \bigcup_n \overline{N_n} = \emptyset$, and the
empty set is dense only in the empty space. So $X$ is empty, and in particular
has at most one point. $\blacksquare$

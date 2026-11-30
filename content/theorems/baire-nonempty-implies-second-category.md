---
name: A nonempty Baire space is of second category
kind: implication
hypotheses: [baire]
conclusion: second-category
conditions: [nonempty]
status: lean
lean: TopologyByExample.not_isMeagre_univ_of_baireSpace
---
## Statement

Every nonempty [Baire space](../properties/baire.md) is
[of second category](../properties/second-category.md).

## Proof

Let $X$ be a nonempty Baire space, and suppose that $X$ is the union of nowhere
dense sets $N_0, N_1, \dots$. Each set $G_n = X \setminus \overline{N_n}$ is open,
and dense: a nonempty open set disjoint from $G_n$ would lie in
$\overline{N_n}$, which has empty interior. Since $X$ is a Baire space,
$\bigcap_n G_n$ is dense in $X$, and since $X$ is nonempty, a dense subset of
$X$ is nonempty. But $\bigcap_n G_n = X \setminus \bigcup_n \overline{N_n}$ is
empty, a contradiction. $\blacksquare$

Nonemptiness is needed: the empty space is a Baire space, since its only subset
is dense, but it is the union of the empty family of nowhere dense sets, so it is not
of second category.

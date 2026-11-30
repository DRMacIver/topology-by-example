---
name: Paracompact Hausdorff spaces are normal
kind: implication
hypotheses: [paracompact, t2]
conclusion: normal
status: lean
lean: TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
cross_ids:
  pi-base: [T000170, T000213, T000214, T000281, T000648]
---
## Statement

Every [paracompact](../properties/paracompact.md) Hausdorff space is
[normal](../properties/normal.md).

## Proof

Let $X$ be paracompact and Hausdorff. We show that $X$ is
[regular](../properties/regular.md); then $X$ is normal because
[paracompact regular spaces are normal](paracompact-regular-implies-normal.md).

The proof of that theorem establishes, for any paracompact space, the following
lemma: if $A$ and $B$ are closed sets such that every $b \in B$ has an open
neighbourhood $O_b$ with $\overline{O_b} \cap A = \emptyset$, then there are
disjoint open sets $U \supseteq A$ and $V \supseteq B$. We recall its proof. The
sets $O_b$, $b \in B$, and $X \setminus B$ form an open cover of $X$; let
$\mathcal{W}$ be a locally finite open refinement of it covering $X$, and let $V$
be the union of the members of $\mathcal{W}$ meeting $B$. Each such member lies
in some $O_b$, so its closure misses $A$. A point $x$ outside all these closures
has an open neighbourhood $N$ meeting only finitely many members
$W_1, \dots, W_k$ of $\mathcal{W}$, and
$N \setminus (\overline{W_1} \cup \dots \cup \overline{W_k})$ is then a
neighbourhood of $x$ missing $V$; so $\overline{V}$ is the union of these
closures and misses $A$. Then $V \supseteq B$ and $U = X \setminus \overline{V}$
are the required open sets.

*Regularity.* Let $C \subseteq X$ be closed and $x \notin C$. For each $c \in C$
the Hausdorff property gives disjoint open sets $P \ni x$ and $O_c \ni c$; then
$X \setminus P$ is a closed set containing $O_c$, so
$x \notin \overline{O_c}$, that is, $\overline{O_c} \cap \{x\} = \emptyset$. The
set $\{x\}$ is closed, as $X$ is Hausdorff. The lemma, applied to $A = \{x\}$ and
$B = C$, gives disjoint open sets containing $x$ and $C$. So $X$ is regular.
$\blacksquare$

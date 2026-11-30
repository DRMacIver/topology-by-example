---
name: Paracompact Hausdorff spaces are normal
kind: implication
hypotheses: [paracompact, t2]
conclusion: normal
status: lean
lean: TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
cross_ids:
  pi-base: [T000170, T000213, T000214, T000281, T000648]
references:
  - {source: willard, locator: "20.10", note: "paracompact spaces include the Hausdorff property there"}
---
## Statement

Every [paracompact](../properties/paracompact.md) Hausdorff space is
[normal](../properties/normal.md).

## Proof

Let $X$ be paracompact and Hausdorff. We show that $X$ is
[regular](../properties/regular.md); then $X$ is normal because
[paracompact regular spaces are normal](paracompact-regular-implies-normal.md).

The proof of that theorem begins with a lemma that holds in every paracompact
space $X$, and we use it again here: if $A$ and $B$ are closed sets such that every
$b \in B$ has an open neighbourhood $O_b$ with $\overline{O_b} \cap A = \emptyset$,
then there are disjoint open sets $U \supseteq A$ and $V \supseteq B$. (Regularity is
used there only afterwards, to supply the neighbourhoods $O_b$.)

*Regularity.* Let $C \subseteq X$ be closed and $x \notin C$. For each $c \in C$
the Hausdorff property gives disjoint open sets $P \ni x$ and $O_c \ni c$; then
$X \setminus P$ is a closed set containing $O_c$, so
$x \notin \overline{O_c}$, that is, $\overline{O_c} \cap \{x\} = \emptyset$. The
set $\{x\}$ is closed, as $X$ is Hausdorff. The lemma, applied to $A = \{x\}$ and
$B = C$, gives disjoint open sets containing $x$ and $C$. So $X$ is regular.
$\blacksquare$

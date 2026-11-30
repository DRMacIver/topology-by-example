---
name: Almost discrete spaces are completely normal
kind: implication
hypotheses: [almost-discrete]
conclusion: completely-normal
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace
cross_ids:
  pi-base: [T000575, T000666]
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is
[completely normal](../properties/completely-normal.md).

## Proof

Let $X$ be almost discrete, with $p$ its only point that is not isolated. Every
set $S \subseteq X$ with $p \notin S$ is open, as the union of the open sets
$\{x\}$, $x \in S$.

Let $A, B \subseteq X$ be separated: $\overline{A} \cap B = \emptyset$ and
$A \cap \overline{B} = \emptyset$. We find disjoint open sets $U \supseteq A$ and
$V \supseteq B$.

*Case $p \notin B$.* Then $V = B$ is open, and $U = X \setminus \overline{B}$ is
open and contains $A$. They are disjoint.

*Case $p \in B$.* Then $p \notin A$, since $A \cap B \subseteq A \cap \overline{B}$
is empty. So $U = A$ is open, and $V = X \setminus \overline{A}$ is open, contains
$B$ and is disjoint from $A$. $\blacksquare$

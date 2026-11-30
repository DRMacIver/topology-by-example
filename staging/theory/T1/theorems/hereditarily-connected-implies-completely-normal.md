---
name: Hereditarily connected spaces are completely normal
kind: implication
hypotheses: [hereditarily-connected]
conclusion: completely-normal
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.completelyNormalSpace
cross_ids:
  pi-base: [T000547]
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[completely normal](../properties/completely-normal.md).

## Proof

Let $X$ be hereditarily connected and let $A, B \subseteq X$ be separated:
$\overline{A} \cap B = \emptyset$ and $A \cap \overline{B} = \emptyset$. We show
that $A$ or $B$ is empty; then $\emptyset$ and $X$ are disjoint open sets
containing them.

Suppose that $a \in A$ and $b \in B$. The sets $U = X \setminus \overline{B}$ and
$V = X \setminus \overline{A}$ are open, $A \subseteq U$ and $B \subseteq V$. The
open sets of $X$ form a chain. If $U \subseteq V$, then
$a \in V = X \setminus \overline{A}$, which is impossible as
$a \in A \subseteq \overline{A}$. If $V \subseteq U$, then $b \in U$, which is
impossible in the same way. $\blacksquare$

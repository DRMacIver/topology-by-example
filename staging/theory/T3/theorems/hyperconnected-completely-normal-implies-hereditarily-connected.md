---
name: Completely normal hyperconnected spaces are hereditarily connected
kind: implication
hypotheses: [hyperconnected, completely-normal]
conclusion: hereditarily-connected
status: lean
lean: TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
cross_ids:
  pi-base: [T000548]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[completely normal](../properties/completely-normal.md) space is
[hereditarily connected](../properties/hereditarily-connected.md).

## Proof

Let $X$ be such a space and $S \subseteq X$. Suppose, for a contradiction, that
there are open sets $U, V \subseteq X$ with $S \subseteq U \cup V$, $S \cap U$ and
$S \cap V$ nonempty, and $S \cap U \cap V$ empty. Put $A = S \cap U$ and
$B = S \cap V$.

*$A$ and $B$ are separated.* If $y \in B$ lay in $\overline{A}$, the open set
$V \ni y$ would meet $A$ in a point of $S \cap U \cap V$; so
$\overline{A} \cap B = \emptyset$. Exchanging the roles of $U$ and $V$ gives
$A \cap \overline{B} = \emptyset$.

Since $X$ is completely normal, there are disjoint open sets $U' \supseteq A$ and
$V' \supseteq B$. Both are nonempty, since $A$ and $B$ are. But any two nonempty
open sets of a hyperconnected space meet, a contradiction.

So $S$ is not the union of two disjoint nonempty sets open in $S$: every subset of
$X$ is connected. $\blacksquare$

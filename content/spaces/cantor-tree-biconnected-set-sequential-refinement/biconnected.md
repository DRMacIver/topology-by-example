---
value: true
status: lean
lean: TopologyByExample.LiphamRefined.SequentialRefinement.biconnectedSpace
---
## Proof

We show that a set $C \subseteq M$ with at least two points is connected in $X$ if and only
if it is connected in $M$. One direction holds because the topology of $X$ is finer.

Let $C$ be connected in $M$ and suppose that $C = A \sqcup B$ with $A, B$ nonempty and open in $C$ for
the topology of $X$. If $p \notin C$, the two topologies agree on $C$, which is impossible; so let
$p \in A$. There is an open neighbourhood $V$ of $p$ in $M$ with $(V \setminus S) \cap C \subseteq A$.
Suppose that $x \in V \cap B$. Then $x \in S$, and since the only limit of $S$ is $p$ there is a
neighbourhood $W \subseteq V$ of $x$ in $M$ with $p \notin W$, $W \cap S = \{x\}$ and $W \cap C \subseteq B$. The points
of $W \cap C$ other than $x$ lie in $(V \setminus S) \cap C \subseteq A$, so there are none: $x$ is
isolated in $C$, contrary to the connectedness of $C$. Hence $V \cap C \subseteq A$, and $A, B$ are
open in $C$ for the topology of $M$ too, a contradiction.

So $X$ and $M$ have the same connected subsets. Since $M$ is
[biconnected](../cantor-tree-biconnected-set/biconnected.md), so is $X$; and any two connected subsets of
$X$ with at least two points meet in $D$. $\blacksquare$

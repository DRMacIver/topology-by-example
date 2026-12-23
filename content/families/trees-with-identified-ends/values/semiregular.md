---
property: semiregular
value: true
status: lean
lean: TopologyByExample.BranchingSequences.GluedTree.semiregularSpace
lean_proof: "TopologyByExample.BranchingSequences.GluedTree.semiregularSpace B"
---
Let $D\subseteq L$ be the set of all points that belong to no pair. It contains all points that are not ends, so it is dense in $L$.

*If $U,V\subseteq L$ are open and $U^\circ\subseteq\overline{V^\circ}$, then $U\subseteq\overline V$.* Otherwise the nonempty open set $U\setminus\overline V$ contains a point $a\in D$. Then $a\in U^\circ$, and $(L\setminus\overline V)^\circ$ is a neighbourhood of $a$ that is disjoint from $V^\circ$, a contradiction.

Let $p$ be a point of the space, and let $W\subseteq L$ be an open set with $p\in W^\circ$. The point $p$ has at most two representatives, and $L$ is metrizable. So there is an open set $A\subseteq L$ that contains the representatives of $p$ such that $\overline A\subseteq W$. Let $V$ be the interior of $\overline A$ in $L$. Then $p\in V^\circ\subseteq W^\circ$, and $V$ is the interior of its closure. We show that $V^\circ$ is also the interior of its closure. Let $q$ be an interior point of the closure of $V^\circ$. There is an open set $U\subseteq L$ with $q\in U^\circ\subseteq\overline{V^\circ}$. Then $U\subseteq\overline V$ by the statement above, and so $U\subseteq V$. Hence $q\in V^\circ$. $\blacksquare$

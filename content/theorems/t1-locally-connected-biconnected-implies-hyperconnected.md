---
name: T₁ locally connected biconnected spaces are hyperconnected
kind: implication
hypotheses: [t1, locally-connected, biconnected]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
---
## Statement

Every [T₁](../properties/t1.md) [locally connected](../properties/locally-connected.md)
[biconnected](../properties/biconnected.md) space is
[hyperconnected](../properties/hyperconnected.md).

## Proof

Let $X$ be a T₁, locally connected, biconnected space, and let $U, V \subseteq X$ be nonempty open
sets. We show that $U \cap V$ is nonempty.

If $X$ has at most one point, then $U = V = X$ and $U \cap V$ is nonempty. Suppose now that $X$
has at least two points. Then $X$ has no isolated point: if $\{x\}$ were open, then since $X$ is
T₁ the singleton $\{x\}$ would be clopen, proper, and nonempty, contradicting connectedness of $X$.

Choose $x \in U$ and $y \in V$, and let $C$ be the connected component of $x$ in $U$ and $D$ the
connected component of $y$ in $V$. Because $X$ is locally connected, both $C$ and $D$ are open in
$X$. Neither $C$ nor $D$ can be a singleton, since $X$ has no isolated points; hence both $C$ and
$D$ are connected subsets of $X$ with at least two points.

Because $X$ is biconnected, no two disjoint connected subsets of $X$ can each have at least two
points. Therefore $C \cap D$ is nonempty, and since $C \subseteq U$ and $D \subseteq V$, the
intersection $U \cap V$ is nonempty. $\blacksquare$

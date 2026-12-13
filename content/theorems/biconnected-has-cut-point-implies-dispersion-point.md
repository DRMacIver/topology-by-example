---
name: A biconnected space with a cut point has a dispersion point
kind: implication
hypotheses: [biconnected, has-cut-point]
conclusion: has-dispersion-point
status: lean
lean: TopologyByExample.BiconnectedSpace.hasDispersionPoint_of_hasCutPoint
---
## Statement

Every [biconnected](../properties/biconnected.md) space with a [cut point](../properties/has-cut-point.md)
has a [dispersion point](../properties/has-dispersion-point.md).

## Proof

Let $p$ be a cut point of $X$ and let $A,B$ separate $X \setminus \{p\}$.
Then $B \cup \{p\}$ is connected. Indeed, if it split into separated sets
$C,D$ with $p \in C$, then $D \subseteq B$ would also be separated from $A$.
Thus $D$ and $A \cup C$ would separate $X$.

Any connected subset of $X \setminus \{p\}$ lies on one side, say in $A$.
It is disjoint from the connected set $B \cup \{p\}$, which contains at least
two points. By [biconnectedness](disjoint-connected-subsets-of-biconnected.md),
it therefore contains at most one point. Hence $p$ is a dispersion point. $\blacksquare$

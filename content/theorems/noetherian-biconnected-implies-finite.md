---
name: Biconnected Noetherian spaces are finite
kind: implication
hypotheses: [noetherian, biconnected]
conclusion: finite
status: lean
lean: TopologyByExample.BiconnectedSpace.finite_of_noetherianSpace
---
## Statement

Every [Noetherian](../properties/noetherian.md) [biconnected](../properties/biconnected.md) space is [finite](../properties/finite.md).

## Proof

Suppose $X$ is Noetherian, biconnected and infinite. The closed sets of $X$ satisfy the descending chain condition, so there is an infinite closed set $S$ that is minimal among infinite closed sets: every closed proper subset of $S$ is finite. Then $S$ is irreducible, since a union of two finite closed proper subsets would be finite. A subset of $S$ that is infinite is not contained in a closed proper subset of $S$, so it is dense in $S$.

Split $S$ into two disjoint infinite sets $P$ and $Q$. Each is dense in the irreducible set $S$, hence irreducible, hence connected, and each has more than one point. This contradicts the theorem that of two [disjoint connected subsets of a biconnected space](disjoint-connected-subsets-of-biconnected.md) one has at most one point. $\blacksquare$

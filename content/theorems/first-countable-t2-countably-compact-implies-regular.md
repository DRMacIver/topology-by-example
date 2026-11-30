---
name: First countable, countably compact Hausdorff spaces are regular
kind: implication
hypotheses: [first-countable, t2, countably-compact]
conclusion: regular
status: lean
lean: TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace
cross_ids:
  pi-base: [T000028, T000146]
---
## Statement

Every [first countable](../properties/first-countable.md), Hausdorff,
[countably compact](../properties/countably-compact.md) space is
[regular](../properties/regular.md).

## Proof

Let $X$ be first countable, Hausdorff and countably compact, let $F \subseteq X$
be closed and $x \notin F$. A closed subset of a countably compact space is
countably compact: a sequence in $F$ has a cluster point in $X$, which lies in $F$
since $F$ is closed. The point $x$ has a countable neighbourhood base, and since
$X$ is Hausdorff, $x$ and each point of $F$ have disjoint neighbourhoods. By the
theorem that
[a countably compact set and a point with a countable neighbourhood base, separated from each point of the set, have disjoint neighbourhoods](countably-compact-set-point-disjoint-neighbourhoods.md),
there are disjoint open sets $U \ni x$ and $V \supseteq F$. $\blacksquare$

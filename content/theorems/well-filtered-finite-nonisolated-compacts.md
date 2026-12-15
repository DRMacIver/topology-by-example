---
name: Well-filteredness from finite intersections with the nonisolated points
kind: general
concerns: {properties: [well-filtered, compact]}
status: lean
lean: TopologyByExample.wellFiltered_of_finite_nonisolated_compacts
---
## Statement

Suppose every compact subset of $X$ contains only finitely many points
that are nonisolated in $X$. Then $X$ is
[well-filtered](../properties/well-filtered.md).

## Proof

Let $\mathcal K$ be a filtered family of compact saturated sets with
intersection contained in the open set $U$. Given a member $K$ and a
finite set $F$ disjoint from $U$, we can find a member contained in
$K$ and missing $F$. Indeed each point of $F$ is missing from some
member, so we can use filteredness finitely many times.

Start with any $K$ and apply this observation to the nonisolated points
in $K\setminus U$. This gives $L\in\mathcal K$ contained in $K$ with
$L\setminus U$ consisting of isolated points. Since $L\setminus U$ is
also compact it is finite. Applying the observation again gives a
member contained in $U$. $\blacksquare$

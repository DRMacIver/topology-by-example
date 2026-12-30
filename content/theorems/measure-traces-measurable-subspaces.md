---
name: 'Borel sets and strongly Choquet subspaces of a measure refinement'
kind: general
concerns:
  properties: [strongly-choquet, baire, gdelta-diagonal]
status: lean
lean: TopologyByExample.MeasureInterval.measurable_subspaces
references:
  - {source: tall-1976-density-topology, locator: "Theorem 2.6, p. 276", note: "Borel sets of the density topology are the measurable sets"}
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md)
of a Lebesgue measurable set $S$ of finite measure.
The following are equivalent for $A\subseteq X$.

1. $A$ has the [property of Baire](../glossary/meagre-and-nowhere-dense.md) in $X$.
2. $A$ is Borel in $X$.
3. $A$ is Lebesgue measurable on the real line.
4. $A$ is [strongly Choquet](../properties/strongly-choquet.md)
   in the subspace topology.

## Proof

*Baire property and Borel sets.* All Borel sets have the property
of Baire. Conversely, suppose $A$ differs from an open set $U$
by a meagre set. By [the description of meagre sets](measure-traces-null.md),
both $A\setminus U$ and $U\setminus A$ are closed and discrete.
Thus
$$
A=(U\setminus(U\setminus A))\cup(A\setminus U)
$$
is a union of an open set and a closed discrete set.

*From the Baire property to Lebesgue measurability.* The open set
$U$ differs from $\overline U$ by a nowhere dense set. Thus $A$
agrees up to a null set with the
[single trace](measure-traces-closures.md) $\overline U=V^*$.
The set of real points accepting $V$ agrees almost everywhere with
$V$, and $X$ agrees with $S$ off a null set. Therefore $V^*$
agrees almost everywhere with $S\cap V$, which is Lebesgue measurable.

*From Lebesgue measurability to the game.* The
[compact neighbourhood image theorem](measure-traces-compact-images.md)
gives a winning strategy in $A$.

*From the game to the Baire property.* The identity from $X$ into
the Euclidean line is a continuous injection, since ordinary
neighbourhoods are accepted and $K^*\subseteq K$ for every Euclidean
closed set $K$. Thus the diagonal of $X$ is the inverse image of the
closed diagonal of the plane, so $X$ has a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md). The [strongly Choquet subspace theorem](strongly-choquet-subspace-baire-property.md)
gives the property of Baire in $X$. $\blacksquare$

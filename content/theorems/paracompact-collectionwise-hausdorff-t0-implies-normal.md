---
name: Paracompact collectionwise Hausdorff T₀ spaces are normal
kind: implication
hypotheses: [paracompact, collectionwise-hausdorff, t0]
conclusion: normal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.normal_of_t0
---
## Statement

Every [paracompact](../properties/paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space is [normal](../properties/normal.md).

## Proof

Every point [specialises to a closed point](t0-submetacompact-nonempty-implies-has-closed-point.md)
since a locally finite refinement is point finite, giving submetacompactness.
For disjoint closed sets $A,B$, each $a\in A$ and $b\in B$ therefore
have disjoint open neighbourhoods. Indeed, their chosen closed
specialisations lie in $A$ and $B$ and form a closed discrete pair.
Disjoint open neighbourhoods of the pair contain $a$ and $b$ respectively.

Suppose each point of a closed set $F$ has an open neighbourhood
whose closure misses $S$. Add $X\setminus F$ to these neighbourhoods
and take a locally finite open refinement. The union of its members
meeting $F$ covers $F$, and its closure still misses $S$ by local
finiteness. Thus $F$ and $S$ have disjoint open neighbourhoods.

Apply this first to $F=B$ and $S=\{a\}$ for each $a\in A$, then to
$F=A$ and $S=B$. $\blacksquare$

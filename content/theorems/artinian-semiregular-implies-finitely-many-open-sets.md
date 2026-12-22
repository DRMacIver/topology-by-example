---
name: Semiregular Artinian spaces have finite topologies
kind: implication
hypotheses: [artinian, semiregular]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.ArtinianSpace.finiteOpens_of_semiregular
---
## Statement

Every [semiregular](../properties/semiregular.md)
[Artinian](../properties/artinian.md) space has
[finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Choose a [finite dense set](artinian-subsets-have-finite-cofinal-sets.md)
$F$. For any open set $U$, the set $U\cap F$ is dense in $U$. Thus if
$U$ is [regular open](../glossary/regular-open-set.md), then
$$
U=\operatorname{int}\overline{U\cap F}.
$$
There are only finitely many choices for $U\cap F$, so there are only
finitely many regular open sets. These form a base. Every open set is a
union of members of this finite base. $\blacksquare$

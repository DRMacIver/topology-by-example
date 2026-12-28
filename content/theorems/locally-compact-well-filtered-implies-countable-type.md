---
name: Locally compact well-filtered spaces are of countable type
kind: implication
hypotheses: [locally-compact, well-filtered]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_locallyCompact_wellFiltered
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md) space is
[of countable type](../properties/countable-type.md).

## Proof

Let $K$ be compact. Every open neighbourhood of $K$ contains a compact
saturated neighbourhood of $K$. Indeed, take a compact neighbourhood
inside the given open set at each point of $K$, and use a finite union
whose interior contains $K$. Replace this union by the intersection
of its open neighbourhoods. This saturation is still compact, since
finitely many members of an open cover of the saturation cover the
original compact set and hence cover its saturation.

Choose compact saturated neighbourhoods $C_n$ of $K$ successively with
$C_{n+1}\subseteq\operatorname{int} C_n$. Set $L=\bigcap_n C_n$.
Well-filteredness puts some $C_n$ inside any open neighbourhood of $L$.
In particular, the union of any open cover of $L$ contains some $C_n$,
and finitely many members cover that $C_n$. Thus $L$ is compact.
The interiors of the $C_n$ form a countable outer base at $L$,
since each contains $C_{n+1}$ and hence $L$. $\blacksquare$

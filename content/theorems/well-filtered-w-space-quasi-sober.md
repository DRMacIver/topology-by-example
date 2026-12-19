---
name: Well-filtered $W$-spaces are quasi-sober
kind: implication
hypotheses: [well-filtered, w-space]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.WSpace.quasiSober
---
## Statement

Every [well-filtered](../properties/well-filtered.md)
[$W$-space](../properties/w-space.md) is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set and $a,b\in F$. Choose
a [sequence in $F$](w-space-irreducible-simultaneous-limits.md)
converging to $a$, $b$ and every one of its terms. Each tail is
compact since it contains one of its limits. Its saturation is also
compact, as every open union covering a set covers its saturation.

The saturated tails decrease and meet $F$. By well-filteredness
applied to $X\setminus F$, their intersection meets $F$ at some $p$.
Every open neighbourhood of $a$ or $b$ contains a tail and hence $p$.

Thus the saturations of the singletons in $F$ form a filtered family
of compact saturated sets. Apply well-filteredness again to find
$z\in F$ belonging to all of them. Every open set meeting $F$ contains
$z$, so $F=\overline{\{z\}}$. $\blacksquare$

---
name: Closedness of countably compact subsets under countable closed pseudocharacter
kind: implication
hypotheses: [countable-closed-pseudocharacter]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.stronglyKC
---
## Statement

Every space of [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
is [strongly KC](../properties/strongly-kc.md).

## Proof

Let $K$ be countably compact and $x\notin K$. Choose open neighbourhoods
$U_n$ of $x$ whose closures intersect in $\{x\}$. Taking successive
finite intersections, we may suppose that the $U_n$ decrease.

The complements of their closures form an increasing open cover of $K$.
Some finite subfamily covers $K$, so a single member does. The corresponding
$U_n$ misses $K$. Thus $K$ is closed. $\blacksquare$

---
name: Closed pseudocharacter in semiregular feebly compact spaces
kind: implication
hypotheses: [semiregular, feebly-compact, countable-closed-pseudocharacter]
conclusion: first-countable
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.firstCountable
---
## Statement

A [semiregular](../properties/semiregular.md)
[feebly compact](../properties/feebly-compact.md) space of
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
is [first countable](../properties/first-countable.md).

## Proof

At $x$ choose open neighbourhoods $W_n$ whose closures intersect in
$\{x\}$. By taking successive finite intersections we may suppose they
decrease. We show that they form a local base.

Let $U$ be a regular open neighbourhood of $x$. If no $W_n$ lies in
$U$, each $W_n\setminus\overline U$ is nonempty, since an open subset
of $\overline U$ lies in $U$. By feeble compactness there is a point
each of whose neighbourhoods meets infinitely many of these differences.
It belongs to every $\overline{W_n}$, so it is $x$. But $U$ meets none
of the differences. This proves the claim since the regular open sets
form a base. $\blacksquare$

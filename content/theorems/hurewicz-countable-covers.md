---
name: Countable covers by Hurewicz subspaces
kind: general
concerns: {properties: [hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.of_countable_cover
---
## Statement

If $X=\bigcup_{i\in\mathbb N} A_i$ and each $A_i$ is
[Hurewicz](../properties/hurewicz.md), then $X$ is Hurewicz.

## Proof

Restrict a sequence of open covers $(\mathcal U_n)$ to each $A_i$.
Use [indexed Hurewicz selection](hurewicz-indexed-selections.md)
with the original cover members as indices. This gives finite
$\mathcal F_{i,n}\subseteq\mathcal U_n$ such that each point of $A_i$
belongs to $\bigcup\mathcal F_{i,n}$ for all sufficiently large $n$.
In round $n$ take $\bigcup_{i<n}\mathcal F_{i,n}$. These selections
are finite and eventually cover each point of every $A_i$. $\blacksquare$

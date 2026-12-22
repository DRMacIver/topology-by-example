---
name: Strong fan tightness in Fréchet–Urysohn $\alpha_4$ spaces
kind: implication
hypotheses: [frechet-urysohn, alpha-4]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.of_frechet_alphaFour
---
## Statement

A [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
[property $\alpha_4$](../properties/alpha-4.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Let $x\in\overline{A_n}$ for every $n$, and let $P$ be the intersection
of all neighbourhoods of $x$. If some $A_n$ meets $P$, select a point of
$P$ there and choose arbitrarily from the other sets.

Otherwise, for each $n$ take a sequence in $A_n$ converging to $x$.
Its range is infinite, since a finite set disjoint from $P$ misses
some neighbourhood of $x$. Thin these ranges to pairwise disjoint
infinite sets $S_n$. To do so, enumerate $\mathbb N^2$ and at $(n,k)$
take a fresh point of the $n$th range for $S_n$.

By $\alpha_4$ some set $B$ converges to $x$ and meets infinitely many
$S_n$. Choose $a_n\in B\cap S_n$ whenever possible, and otherwise
choose any $a_n\in A_n$. The points chosen in $B\cap S_n$ are all
distinct, so every neighbourhood of $x$ contains one of them. $\blacksquare$

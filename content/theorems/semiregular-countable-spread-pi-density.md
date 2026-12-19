---
name: 'Density in semiregular spaces of countable spread and countable $\pi$-character'
kind: implication
hypotheses: [countable-spread, semiregular, countable-pi-character]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.SpreadDensity.semiregular_pi
lean_proof: "@TopologyByExample.SpreadDensity.semiregular_pi X t h1 h2 h3"
---
## Statement

Every [semiregular](../properties/semiregular.md) space of
[countable spread](../properties/countable-spread.md) and
[countable $\pi$-character](../properties/countable-pi-character.md) has
[density at most the continuum](../properties/density-at-most-c.md).

## Proof

For each $x\in X$ take a countable local $\pi$-base $\mathcal B_x$.
Choose one point from each member and let $B_x$ be the set of chosen
points. By semiregularity each point outside $\overline{B_x}$ has a
regular open neighbourhood missing $B_x$.

Let $U$ be any regular open set missing $B_x$. Every member $W$
of $\mathcal B_x$ meets $X\setminus\overline U$. Otherwise openness
would give $W\subseteq\operatorname{int}\overline U=U$, contrary to
the choice of $B_x$. Choosing one point from each such intersection
gives a countable set meeting every neighbourhood of $x$. The
[density criterion](countable-spread-exteriors-density.md) now
applies. $\blacksquare$

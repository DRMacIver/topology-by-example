---
name: Menger selection on a summand
kind: transfer
operator: sum
clauses:
  - [~result.menger, arg1.menger]
  - [~result.omega-menger, arg1.omega-menger]
  - [~result.k-menger, arg1.k-menger]
status: lean
lean: TopologyByExample.CoverGames.SumCovers.restrict
lean_proof: "⟨TopologyByExample.CoverGames.SumCovers.restrict, TopologyByExample.CoverGames.SumCovers.restrict, TopologyByExample.CoverGames.SumCovers.restrict⟩"
---
## Statement

If the [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[Menger](../properties/menger.md),
[$\omega$-Menger](../properties/omega-menger.md) or
[$k$-Menger](../properties/k-menger.md), then $X$ has the corresponding
property.

## Proof

Given a sequence of covers of $X$, adjoin the whole of $Y$ to every
member. This preserves openness and properness. Every point of $Y$ lies
in every enlarged member. A finite or compact subset of the sum meets
the closed summand $X$ in a finite or compact set, respectively. Thus
the enlarged covers are of the required kind.

Make the finite selections on the sum and intersect each selected member
with $X$. These traces are members of the original covers. Every point,
finite set or compact set of $X$ is also one in the sum, so the selected
traces give the required cover of $X$. $\blacksquare$

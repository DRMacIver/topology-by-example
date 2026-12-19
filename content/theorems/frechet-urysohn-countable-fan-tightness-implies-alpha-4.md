---
name: Countable fan tightness gives $\alpha_4$ in Fréchet–Urysohn spaces
kind: implication
hypotheses: [frechet-urysohn, countable-fan-tightness]
conclusion: alpha-4
status: lean
lean: TopologyByExample.FanTightness.alphaFour
---
## Statement

A [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md) has
[property $\alpha_4$](../properties/alpha-4.md).

## Proof

Let each countably infinite set $S_n$ converge to $x$. Write $P$ for
the intersection of the neighbourhoods of $x$. If $S_n\cap P$ is
infinite for infinitely many $n$, then $P\cap\bigcup_n S_n$ is
itself a countably infinite convergent set meeting all those $S_n$.

Otherwise discard finitely many initial sets. Each remaining $S_n$
has only finitely many points in $P$, so $x\in\overline{S_n\setminus P}$.
Select finite $B_n\subseteq S_n\setminus P$ with $x$ in the closure
of their union. Take a sequence in the union converging to $x$.
Its range is infinite because a finite set disjoint from $P$ misses
some neighbourhood of $x$. This range converges to $x$ and must
meet infinitely many of the finite $B_n$, hence infinitely many $S_n$. $\blacksquare$

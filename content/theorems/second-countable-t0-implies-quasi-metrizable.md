---
name: Every second countable T₀ space is quasi-metrizable
kind: implication
hypotheses: [second-countable, t0]
conclusion: quasi-metrizable
status: lean
lean: TopologyByExample.quasiMetrizable_of_secondCountable
---
## Statement

Every [second countable](../properties/second-countable.md) [T₀](../properties/t0.md) space is [quasi-metrizable](../properties/quasi-metrizable.md).

## Proof

Enumerate a base as $(B_n)$, adjoining the empty set and allowing repetitions. Put
$$d(x,y)=\sup\bigl(\{0\}\cup\{1/(n+1):x\in B_n,\ y\notin B_n\}\bigr).$$
A basic open separating $x$ from $z$ in this direction separates $x$ from $y$ or $y$ from $z$. This gives the triangle inequality. The $T_0$ axiom gives two-sided separation. A forward ball imposes only finitely many basic membership conditions, and a ball of radius $1/(n+1)$ about a point of $B_n$ lies in $B_n$. $\blacksquare$

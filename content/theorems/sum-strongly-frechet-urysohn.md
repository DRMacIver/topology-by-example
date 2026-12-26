---
name: Strong Fréchet–Urysohn selection in sums
kind: transfer
operator: sum
rule: iff-all
property: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
if and only if both summands are strongly Fréchet–Urysohn.

## Proof

The property [passes to subspaces](strong-frechet-induced.md).
Conversely, let $A_n$ decrease and let $x\in\bigcap_n\overline{A_n}$.
Intersect each $A_n$ with
the summand containing $x$. Its openness ensures that $x$ is in each
relative closure, and the intersections still decrease.
Select a convergent sequence there and use continuity of the inclusion. $\blacksquare$

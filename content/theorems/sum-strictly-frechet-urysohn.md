---
name: Strict Fréchet–Urysohn selection in sums
kind: transfer
operator: sum
rule: iff-all
property: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md)
if and only if both summands are strictly Fréchet–Urysohn.

## Proof

The property [passes to subspaces](strict-frechet-induced.md).
Conversely, given $x\in\bigcap_n\overline{A_n}$, intersect each set with
the summand containing $x$. Its openness ensures that $x$ is in each
relative closure. This operation preserves any nesting of the sets.
Select a convergent sequence there and use continuity of the inclusion. $\blacksquare$

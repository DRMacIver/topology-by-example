---
name: A disjoint sum is strategically Menger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: strategically-menger
axioms: []
status: lean
lean: TopologyByExample.SumMenger.strategically_menger_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[strategically Menger](../properties/strategically-menger.md)
if and only if both summands are strategically Menger.

## Proof

Suppose first that the second player has winning strategies on $X$ and $Y$.
Restrict each cover of the sum to both summands and play both strategies.
For each selected trace choose a member of the current cover having that
trace. The resulting family is finite, and the selections cover both
summands over the course of the play. Fixing the choices of representatives
in advance gives a strategy using only the history up to the current turn.

Conversely, given a winning strategy on the sum, extend each cover of $X$
to a cover of the sum by adjoining all of $Y$ to each member. The family
is nonempty even when $X$ is empty, by the definition of a legal cover.
Restrict the finite responses to $X$ to obtain a winning strategy on $X$.
Interchanging the summands gives a strategy on $Y$. $\blacksquare$

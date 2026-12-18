---
name: 'Failure of pseudoradiality in T₁ door spaces'
kind: implication
hypotheses: [door, t1, ~discrete, ~almost-discrete]
conclusion: ~pseudoradial
status: lean
lean: TopologyByExample.DoorSpace.not_pseudoradial
---
## Statement

Every [$T_1$](../properties/t1.md) [door space](../properties/door.md) with at least two nonisolated points fails to be
[pseudoradial](../properties/pseudoradial.md).

## Proof

Suppose a transfinite sequence converges to a point $x$ outside its
range. Each value is eventually avoided by $T_1$. Passing to a cofinal
subsequence, we may suppose the terms distinct. Indeed, fix a cofinal
sequence of indices of length the cofinality of the original index order.
At each stage choose an index beyond the corresponding cofinal index,
all previously chosen indices and all the bounds beyond which their
values are avoided. There are fewer than the cofinality many such bounds.

Let $\mathcal U$ be the ultrafilter in the
[description of the topology](door-ultrafilter-presentation.md).
For every $A\in\mathcal U$, the set $A\cup\{x\}$ is an open neighbourhood
of $x$, so the sequence is eventually in $A$. Colour the indices with
two colours, starting afresh at each limit and changing colour at each
successor. There is no last index, so both colours occur cofinally.
The values at indices of the first colour form a set whose complement
contains the values at indices of the second. One of these two sets
belongs to $\mathcal U$, yet neither contains a tail.

Thus every set is radially closed. Since the space is nondiscrete some
set is not closed. $\blacksquare$

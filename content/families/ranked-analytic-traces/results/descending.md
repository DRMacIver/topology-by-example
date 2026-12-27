---
name: 'A descending trace is not separable'
order: 37
status: lean
lean: TopologyByExample.RankedTrace.Graded.no_separable
---
## Statement

For a surjection $a:B\to\omega_1$ use the reverse order on the grades.
The resulting trace is not separable.

## Proof

The ordinals assigned to any countable set of branches are bounded
by a countable ordinal $\beta$. The nonempty set of branches with
ordinals at least $\beta+1$ is open by the [grading rule](grading.md)
in the reverse order and misses that countable set. $\blacksquare$

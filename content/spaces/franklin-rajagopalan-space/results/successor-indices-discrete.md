---
name: The successor indices form a discrete subspace
status: lean
lean: TopologyByExample.FranklinRajagopalan.discreteTopology_range_index_succ
order: 9
---
## Statement

The set of indices of the form $\beta + 1$, with $\beta < \tau$, is discrete as a
subspace of $X$.

## Proof

Let $\beta < \tau$. The basic set $B(\beta, \beta + 1, \emptyset)$ is open and
contains $\beta + 1$, and an index $\delta$ lies in it only if
$\beta < \delta \le \beta + 1$, that is, $\delta = \beta + 1$. So it meets the set
of successor indices exactly in $\{\beta + 1\}$. $\blacksquare$

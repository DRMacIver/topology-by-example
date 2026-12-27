---
name: 'Compact parts of the interior persist'
status: lean
lean: TopologyByExample.eventually_subset_interior_markedMandelbrotSet
order: 18
---
## Statement

For every compact $C\subseteq\operatorname{int}M$, there is $r>0$
such that $C\subseteq\operatorname{int}M_z$ whenever $|z|<r$.

## Proof

As in the [Hausdorff convergence proof](critical-limit.md), each
point of $C$ has a neighbourhood contained in all sufficiently small
marked sets. Take a finite subcover and the minimum of the finitely
many positive radii. For empty $C$ any radius works. $\blacksquare$

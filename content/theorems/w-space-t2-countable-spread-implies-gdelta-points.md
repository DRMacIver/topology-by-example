---
name: 'Hausdorff $W$-spaces with countable spread have $G_\delta$ points'
kind: implication
hypotheses: [w-space, t2, countable-spread]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.WSpace.gdelta_of_spread
cross_ids:
  pi-base: [T000582]
---
## Statement

Every singleton in a Hausdorff $W$-space of countable spread is a $G_\delta$.

## Proof

Suppose $\{x\}$ is not a $G_\delta$, and fix a winning strategy at $x$.
Choose distinct points $y_\alpha\ne x$ for $\alpha<\omega_1$. At each
stage require the new point to lie in every neighbourhood prescribed
by the strategy after a finite history of earlier points. These are
countably many conditions. Excluding the earlier points adds only
countably many open neighbourhoods of $x$, so the choice is possible.

Every increasing sequence of indices now gives a legal play and hence
a sequence converging to $x$. Thus every neighbourhood of $x$ misses
only finitely many chosen points. Separate any one of them from $x$
by disjoint open sets and remove the finitely many other chosen points
in its open set. This isolates it, contradicting countable spread.
$\blacksquare$

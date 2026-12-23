---
name: 'Compact bounds for isolated points of a Ψ-space'
kind: general
concerns:
  spaces: [mad-psi-space]
  properties: [compact]
status: lean
lean: TopologyByExample.ParameterizedHL.psi_compact_iff
---
## Statement

For a family $\mathcal A$ of subsets of $\mathbb N$, form
$\Psi(\mathcal A)$ by adding a point $p_M$ for each $M\in\mathcal A$.
The natural numbers are isolated and a basic neighbourhood of $p_M$
is $\{p_M\}\cup(M\setminus F)$ for some finite $F\subseteq\mathbb N$.
A set $S\subseteq\mathbb N$ lies in a compact subset of $\Psi(\mathcal A)$
if and only if finitely many members of $\mathcal A$ cover all but finitely
many points of $S$.

## Proof

*From a compact bound.* Cover the space by the sets $\{p_M\}\cup M$
and the isolated singletons. A compact bound for $S$ has a finite
subcover, so the finitely many selected members $M$ cover $S$ apart
from the selected singletons.

*From a finite family.* Each $\{p_M\}\cup M$ is compact. Any open set
containing $p_M$ leaves only finitely many of its points to cover.
Take the union of these compact sets for the finitely many members
and adjoin the remaining finitely many points of $S$. $\blacksquare$

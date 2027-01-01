---
name: 'The ranges of a generalised tower fail $\gamma$-selection'
kind: general
concerns:
  properties: [alpha-2]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.GeneralizedTower.not_selection_codes
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md). Regard
$Y=\{x[\mathbb N]:x\in X\}$ as a subspace of
[Cantor space](../spaces/cantor-set/index.md) by taking
characteristic functions.

The set $Y$ fails [indexed $\gamma$-selection](alpha-branch-tower-indexed.md).
It also fails both [selection principles](selection-principles.md)
$S_1(\Gamma,\Gamma)$ and $S_1(\Omega,\Gamma)$ for open
[$\gamma$-covers and $\omega$-covers](gamma-and-omega-covers.md).

## Proof

The compactified [Ψ-space of the branches](../families/psi-spaces/index.md)
of $Y$ [fails $\alpha_2$](alpha-branch-tower-transition.md).
If $Y$ satisfied $S_1(\Gamma,\Gamma)$, the
[closed membership criterion](alpha-gamma-closed-tests.md)
applied to the inclusion of $Y$ in Cantor space would give
$\alpha_2$ on that compactum.

Indexed selection would imply $S_1(\Gamma,\Gamma)$. Indeed,
from each open $\gamma$-cover take a sequence of distinct
members and express each as the trace on $Y$ of an ambient
open set. In every row each point of $Y$ belongs to all but
finitely many of these open sets. A diagonal covering each point
eventually would give a $\gamma$-cover by taking traces. The
family of traces would be infinite since a point outside any
one of these proper subsets is missed each time it occurs.

Finally $S_1(\Omega,\Gamma)$ would imply $S_1(\Gamma,\Gamma)$
because [every $\gamma$-cover is an $\omega$-cover](gamma-and-omega-covers.md).
Thus all three properties fail. $\blacksquare$

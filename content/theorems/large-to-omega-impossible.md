---
name: 'A large cover that misses a pair'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.not_sFinite_large_omega
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1
---
## Statement

No infinite $T_1$ space has
$S_{\mathrm{fin}}(\Lambda,\Omega)$, where $\Lambda$ denotes the
[large open covers](large-cover-thinning.md).

## Proof

Fix distinct $x,y$. Take all complements of pairs $\{x,z\}$
or $\{y,z\}$ with $z\notin\{x,y\}$. These sets are open.
Each point belongs to infinitely many of them and none contains
both $x$ and $y$. Repeating this large cover rules out
[finite selections](selection-principles.md) giving an
[$\omega$-cover](gamma-and-omega-covers.md). $\blacksquare$

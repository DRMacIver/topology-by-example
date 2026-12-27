---
name: 'Large covers from finite unions'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.uFinite_large_iff
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1
---
## Statement

Suppose $X$ is Lindelöf,
$\Gamma\subseteq\mathcal A\subseteq\mathcal O$ and
$\Lambda\subseteq\mathcal B\subseteq\mathcal O$, where $\Lambda$
denotes [large open covers](large-cover-thinning.md). Then
$U_{\mathrm{fin}}(\mathcal A,\mathcal B)$ holds exactly when $X$
is [Menger](selection-principles.md).

## Proof

Consider first a sequence of ordinary covers with no finite
subcovers. Take countable subcovers. The finite initial unions in
each form an increasing $\gamma$-cover with no finite subcover.
Apply the assumed finite-union selection to these covers. Unpack
the chosen unions to obtain a Menger selection. If any ordinary
cover has a finite subcover that alone suffices for Menger.

Conversely, form the same increasing $\gamma$-covers and
[thin them](large-cover-thinning.md) so that no set recurs
infinitely often. Use Menger on each of infinitely many disjoint
infinite blocks, together exhausting the indices. For each index
choose a single surviving initial union containing all the finitely
many choices there. This is possible by nesting. Every point is
covered in every block and hence by infinitely many distinct
initial unions. Each is the union of a finite selection from
the corresponding original cover. $\blacksquare$

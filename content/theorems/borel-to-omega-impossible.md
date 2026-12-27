---
name: 'An obstruction to Borel omega output'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.not_sFinite_borel_omega
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 2
---
## Statement

No $T_1$ space with at least two points has
$S_{\mathrm{fin}}(\mathcal B,\mathcal B_\Omega)$ for
[countable Borel covers](borel-selection-transfer.md).

## Proof

For distinct points $x,y$, repeat the Borel cover consisting
of the complements of $\{x\}$ and $\{y\}$. No member of any
selection contains the pair $\{x,y\}$. $\blacksquare$

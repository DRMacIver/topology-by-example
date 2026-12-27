---
name: 'A fixed open cover that prevents large output'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.not_sFinite_open_large
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1
---
## Statement

On any $T_1$ space with at least two points,
$S_{\mathrm{fin}}(\mathcal O,\Lambda)$ fails. Here $\Lambda$ is
the family of [large open covers](large-cover-thinning.md).

## Proof

Take distinct points $x,y$ and repeat the open cover
$\{X\setminus\{x\},X\setminus\{y\}\}$. The family obtained by
[finite selections](selection-principles.md) has at most two
distinct members. $\blacksquare$

---
name: 'Borel selections inherited from the open diagram'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.borel_open_reductions
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figures 1 and 2
---
## Statement

The following pairs of [selection principles](selection-principles.md)
for [countable Borel covers](borel-selection-transfer.md) are equivalent
on every space.

| Selection | Equivalent selection |
| --- | --- |
| $S_{\mathrm{fin}}(\mathcal B_\Omega,\mathcal B_\Gamma)$ | $S_1(\mathcal B_\Omega,\mathcal B_\Gamma)$ |
| $S_{\mathrm{fin}}(\mathcal B_\Gamma,\mathcal B_\Gamma)$ | $S_1(\mathcal B_\Gamma,\mathcal B_\Gamma)$ |
| $S_1(\mathcal B_\Omega,\mathcal B)$ | $S_1(\mathcal B,\mathcal B)$ |
| $S_{\mathrm{fin}}(\mathcal B_\Gamma,\mathcal B)$ | $S_{\mathrm{fin}}(\mathcal B,\mathcal B)$ |
| $S_{\mathrm{fin}}(\mathcal B_\Omega,\mathcal B)$ | $S_{\mathrm{fin}}(\mathcal B,\mathcal B)$ |
| $U_{\mathrm{fin}}(\mathcal B,\mathcal B)$ | $S_{\mathrm{fin}}(\mathcal B,\mathcal B)$ |

## Proof

Test both sides in [auxiliary second countable topologies](borel-selection-transfer.md).
In these topologies use the [reductions for $\gamma$ output](gamma-output-reductions.md)
for the first two pairs, the [single-choice reduction](large-single-selection.md)
for the third, the [finite-choice reduction](large-finite-selection.md)
for the next two and the [finite-union reduction](large-union-selection.md)
for the last. All the auxiliary spaces are Lindelöf. $\blacksquare$

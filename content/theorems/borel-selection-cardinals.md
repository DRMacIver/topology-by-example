---
name: 'Critical sizes for countable Borel selections'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.critical_borel
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 2 and §3.1, Figure 3
---
## Statement

For [countable Borel selections](borel-selection-transfer.md) on
real subspaces, the least size of a counterexample to each listed
property is as follows.

| Critical cardinal | Selection properties |
| --- | --- |
| $\mathfrak p$ | $S_1(\mathcal B_\Omega,\mathcal B_\Gamma)$ |
| $\operatorname{cov}(\mathcal M)$ | $S_1(\mathcal B_\Omega,\mathcal B_\Omega)$ and $S_1(\mathcal B,\mathcal B)$ |
| $\mathfrak b$ | $S_1(\mathcal B_\Gamma,\mathcal B_\Gamma)$ and $U_{\mathrm{fin}}(\mathcal B,\mathcal B_\Gamma)$ |
| $\mathfrak d$ | $S_{\mathrm{fin}}(\mathcal B_\Omega,\mathcal B_\Omega)$, $S_1(\mathcal B_\Gamma,\mathcal B_\Omega)$ and $U_{\mathrm{fin}}(\mathcal B,\mathcal B_\Omega)$ |
| $\mathfrak d$ | $S_{\mathrm{fin}}(\mathcal B_\Gamma,\mathcal B_\Omega)$, $S_{\mathrm{fin}}(\mathcal B,\mathcal B)$ and $S_1(\mathcal B_\Gamma,\mathcal B)$ |

## Proof

The lower-bound arguments for
[$\mathfrak p$ and $\operatorname{cov}(\mathcal M)$](selection-single-cardinals.md)
and for [$\mathfrak b$ and $\mathfrak d$](selection-critical-cardinals.md)
use only second countability and the size bound. Thus they work
in every auxiliary second countable topology with Borel opens.
By [transfer](borel-selection-transfer.md) the Borel selections follow.

In the reverse direction the topology of a real subspace itself
is one of these auxiliary topologies. Each sharp counterexample
for the open principle therefore also fails the Borel principle. $\blacksquare$

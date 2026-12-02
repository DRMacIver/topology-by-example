---
name: Eight critical cardinals for open-cover selections
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.bounding_dominating_critical_cardinals
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
- source: tsaban-2017-selection
  locator: Lemmas 1.4 and 2.7
---
## Statement

For a property $P$ of subsets of $\mathbb R$, its *critical cardinal* $\operatorname{non}(P)$ is the least size of a subset failing $P$, when such subsets exist.
For the [open-cover selection properties](selection-principles.md), the following minima are attained.

| Property $P$ | $\operatorname{non}(P)$ |
| --- | --- |
| Hurewicz $=U_{\mathrm{fin}}(\mathcal O,\Gamma)$ | $\mathfrak b$ |
| $S_1(\Gamma,\Gamma)$ | $\mathfrak b$ |
| Menger $=S_{\mathrm{fin}}(\mathcal O,\mathcal O)$ | $\mathfrak d$ |
| $S_1(\Gamma,\mathcal O)$ | $\mathfrak d$ |
| $S_1(\Gamma,\Omega)$ | $\mathfrak d$ |
| $S_{\mathrm{fin}}(\Gamma,\Omega)$ | $\mathfrak d$ |
| $S_{\mathrm{fin}}(\Omega,\Omega)$ | $\mathfrak d$ |
| $U_{\mathrm{fin}}(\mathcal O,\Omega)$ | $\mathfrak d$ |

## Proof

The [small-cardinality bounds](small-cardinal-selection.md) give the lower bounds for Hurewicz, Menger, $S_1(\Gamma,\Gamma)$, $S_1(\Gamma,\Omega)$ and $S_{\mathrm{fin}}(\Omega,\Omega)$.
They also give $S_1(\Gamma,\mathcal O)$ by forgetting the $\omega$ condition and $S_{\mathrm{fin}}(\Gamma,\Omega)$ by taking singleton selections.
For $U_{\mathrm{fin}}(\mathcal O,\Omega)$, replace each countable subcover by its increasing initial unions, which form a $\gamma$-cover whenever there is no finite subcover, and apply $S_1(\Gamma,\Omega)$.

Choose an unbounded family of size $\mathfrak b$ and a dominating family of size $\mathfrak d$ in $\mathbb N^{\mathbb N}$.
This space embeds into the real Cantor set: encode each natural number as the binary sequence having a single $1$ at that index, apply this to each coordinate, and identify the countably many binary coordinates with one binary sequence.
The code is an embedding because the position of the $1$ recovers each natural coordinate continuously on the image.
The usual real Cantor embedding completes the construction.

The resulting real subsets fail Hurewicz and Menger respectively, by the necessary directions of the [continuous-image characterisations](selection-continuous-images.md).
Thus the first and third minima are attained.
The [basic implications](basic-selection-implications.md) give the same upper bounds for $S_1(\Gamma,\Gamma)$ and $S_1(\Gamma,\mathcal O)$, and hence for $S_1(\Gamma,\Omega)$.

Each of the three remaining properties implies Menger.
For $U_{\mathrm{fin}}(\mathcal O,\Omega)$, finite unions covering $X$ give finite selections covering $X$; handle an input with a finite subcover directly.
For $S_{\mathrm{fin}}(\Gamma,\Omega)$, first replace open covers without finite subcovers by their increasing initial unions, then enlarge the finitely many chosen unions to one initial union at each index.
For $S_{\mathrm{fin}}(\Omega,\Omega)$ the same argument applies because these increasing families are also $\omega$-covers.
Consequently the real non-Menger witness gives all the remaining upper bounds. $\blacksquare$

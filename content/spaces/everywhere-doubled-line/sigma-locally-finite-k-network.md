---
value: false
status: lean
lean: TopologyByExample.EverywhereDoubledLine.not_sigmaLocallyFiniteKNetwork
---
Suppose $\mathcal{N}$ were a σ-locally finite $k$-network. Only countably many members meet the lower line. Indeed, for each locally finite family, the lower line has a countable cover by relatively open sets each meeting only finitely many members, since this line is Lindelöf.

For each $x \in [0,1]$, let $q=(x,1)$ and take the compact set $\varphi_q([0,1])$ inside the [open chart](results/locally-homeomorphic-to-the-line.md) $\varphi_q(\mathbb{R})$. Choose a finite cover of this compact set by network members inside the chart, and retain only the members meeting the lower line. Their union meets the lower copy of $[0,1]$ in exactly that interval minus $(x,0)$. Distinct $x$ therefore require distinct finite subfamilies of a countable family, which is impossible. $\blacksquare$

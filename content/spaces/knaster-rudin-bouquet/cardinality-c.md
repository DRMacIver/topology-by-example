---
value: independent
cases:
- axioms: [continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.BouquetClassical.rudin_card
  lean_proof: "by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.cardinalityContinuum_of_alephOmega_le"
- axioms: [~continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.BouquetClassical.rudin_card
  lean_proof: "by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le"
---
## Proof

[Rudin’s space](../rudin-dowker-space/results/cardinal-comparisons.md) has size at least $\mathfrak c$.
The [punctured fan](../punctured-knaster-kuratowski-fan/cardinality-c.md)
has size $\mathfrak c$, and removing the foot does not change this. The bouquet
consists of the feet, the apex and one such open petal per index.
Thus the bouquet and the index space have the same cardinality. By the
[comparison for Rudin’s space](../rudin-dowker-space/cardinality-c.md), the bouquet has size $\mathfrak c$ exactly when $\aleph_\omega\le \mathfrak c$. $\blacksquare$

---
name: 'Under $\diamondsuit_{\mathrm{stat}}$, completely normal Eberlein compacta are hereditarily paracompact'
kind: general
status: lean
axioms: [diamond-for-stationary-systems]
lean: TopologyByExample.CompactHausdorff.diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact
concerns:
  properties: [eberlein-compact, completely-normal, hereditarily-paracompact]
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 15 (Tall), Section 2, pp. 694–700
  note: Fleissner–Watson character reduction and collectionwise Hausdorffness from diamond for stationary systems
- source: encyclopedia-general-topology
  locator: Generalizations of paracompactness, pp. 199–200
  note: paracompactness of normal locally compact metalindelöf spaces under V = L
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md). Every [completely normal](../properties/completely-normal.md) [Eberlein compact](../properties/eberlein-compact.md) space is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Every [Eberlein compact](../properties/eberlein-compact.md) space is [Corson compact](../properties/corson-compact.md), so the result follows immediately from [the corresponding theorem for completely normal Corson compacta under $\diamondsuit_{\mathrm{stat}}$](diamond-stat-corson-completely-normal-hereditarily-paracompact.md). $\blacksquare$

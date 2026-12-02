---
name: Closed G-delta sets in the countable Sorgenfrey power
kind: general
status: lean
lean: TopologyByExample.SorgenfreyPower.isGδ_closed_countable
concerns:
  spaces: [sorgenfrey-line]
references:
  - {source: heath-michael-1971, locator: "Theorem 1.1, p. 185; Proposition 2.1 and Lemma 2.3, pp. 186–187"}
---
## Statement

Every closed subset of the countable product $\mathbb S^{\mathbb N}$ of
Sorgenfrey lines is Gδ.

## Proof

Every finite initial product has Gδ closed sets by the
[finite-power theorem](finite-sorgenfrey-powers-closed-gdelta.md).
The [countable-product criterion](closed-gdelta-countable-products.md)
therefore applies. $\blacksquare$

A space in which every closed set is Gδ is called *perfect*.
Perfect normality additionally requires normality. Even the
[Sorgenfrey plane is not normal](../spaces/sorgenfrey-plane/normal.md).

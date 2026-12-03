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

Every closed subset of the countable product $\mathbb{S}^{\mathbb{N}}$ of copies of the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is a $G_\delta$ set.

## Proof

Every finite product $\mathbb{S}^n$ has the property that every closed subset is a $G_\delta$ set, by the [finite-power theorem](finite-sorgenfrey-powers-closed-gdelta.md). The [countable-product criterion](closed-gdelta-countable-products.md) therefore applies to $\mathbb{S}^{\mathbb{N}}$. $\blacksquare$

A space in which every closed set is a $G_\delta$ set is called *perfect*. [Perfect normality](../properties/perfectly-normal.md) additionally requires normality, which already fails for the Sorgenfrey plane (the [Sorgenfrey plane is not normal](../spaces/sorgenfrey-plane/normal.md)).

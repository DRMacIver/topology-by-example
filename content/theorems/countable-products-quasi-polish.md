---
name: Countable products of quasi-Polish spaces
kind: general
status: lean
lean: TopologyByExample.QuasiPolishSpace.pi
concerns:
  properties: [quasi-polish]
references:
  - {source: de-brecht-quasi-polish, locator: "Corollary 43", note: "the theorem"}
---
## Statement

A countable product of [quasi-Polish](../properties/quasi-polish.md) spaces is quasi-Polish.

## Proof

Use the [complete quasi-metric product theorem](countable-products-completely-quasi-metrizable.md). A countable base consists of cylinders restricting finitely many coordinates to members of countable bases of the factors. $\blacksquare$

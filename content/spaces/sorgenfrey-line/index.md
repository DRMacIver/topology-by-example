---
name: Sorgenfrey line
aliases: [lower limit topology, right half-open interval topology]
cross_ids:
  steen-seebach: [51]
  pi-base: S000043
construction: base
lean:
  type: TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Spaces.SorgenfreyLine
references:
  - {source: steen-seebach-2e, locator: "Example 51", note: "as the right half-open interval topology"}
---
## Definition

The Sorgenfrey line $\mathbb{S}$ is the set $\mathbb{R}$ with the topology whose
base is the family of half-open intervals $[a, b) = \{x : a \le x < b\}$,
$a < b$. (The intervals form a base for a topology because they cover
$\mathbb{R}$ and the intersection of two of them is empty or again such an
interval.)

## Description

The standard example of a first countable, separable, Lindelöf Hausdorff space
that is not second countable, hence not metrizable. Its square is the
[Sorgenfrey plane](../sorgenfrey-plane/index.md).

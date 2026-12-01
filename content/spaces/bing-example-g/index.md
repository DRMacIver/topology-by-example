---
name: "Bing's Example G"
aliases: []
cross_ids:
  steen-seebach: [142]
  pi-base: S000136
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BingExampleG.Space"
  module: TopologyByExample.Spaces.BingExtremal
references:
  - {source: steen-seebach-2e, locator: "Examples 142–143, pp. 157–158"}
---
## Definition

Let $P$ be the power set of $\mathbb R$, and let $X=\{0,1\}^P$. For each $r\in\mathbb R$, define $x_r(A)=1$ exactly when $r\in A$. Write $M=\{x_r:r\in\mathbb R\}$. At points of $M$, use the finite-coordinate neighbourhoods of the product topology; declare every point outside $M$ isolated.

## Description

The space is [completely normal](completely-normal.md) but [not metacompact](metacompact.md). It is [countably paracompact](countably-paracompact.md), and its [closed Michael subspace](../michael-bing-subspace/index.md) is [metacompact](../michael-bing-subspace/metacompact.md).

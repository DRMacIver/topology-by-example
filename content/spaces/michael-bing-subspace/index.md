---
name: "Michael's subspace of Bing's Example G"
aliases: []
cross_ids:
  steen-seebach: [143]
  pi-base: S000137
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BingExampleG.Michael"
  module: TopologyByExample.Spaces.BingExtremal
references:
  - {source: steen-seebach-2e, locator: "Examples 142–143, pp. 157–158"}
---
## Definition

Let $P$ be the power set of $\mathbb R$. In the binary cube $\{0,1\}^P$, write $x_r(A)=1$ exactly when $r\in A$, and put $M=\{x_r:r\in\mathbb R\}$. In [Bing’s topology](../bing-example-g/index.md), principal points $x_r$ retain their finite-coordinate neighbourhoods and other points are isolated. Let $F$ consist of vectors with finite support, where the support is the set of coordinates taking value one. **Michael’s subspace** is $M\cup F$ with the subspace topology. Its complement consists of isolated points, so it is closed.

## Description

The space is [perfectly normal](perfectly-normal.md) and [metacompact](metacompact.md), but [not fully T₄](fully-t4.md). It is therefore not paracompact, since [normal paracompact spaces are fully T₄](../../theorems/normal-paracompact-implies-fully-t4.md).

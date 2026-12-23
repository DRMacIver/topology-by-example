---
name: Countable power of the Sorgenfrey line
construction:
  operator: countable-power
  args: [sorgenfrey-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.OpenProblemSpaceProperties.countablePower_sorgenfreyLine_not_countablyParacompact)"}
lean:
  type: "ℕ → TopologyByExample.SorgenfreyLine"
  module: TopologyByExample.Theorems.OpenProblemSpaceProperties
forms:
  subject: the countable power of the Sorgenfrey line
---
## Definition

The [countable power](../../operators/countable-power.md) $\mathbb{R}_\ell^{\mathbb{N}}$ of the [Sorgenfrey line](../sorgenfrey-line/index.md), endowed with the product topology.

## Description

Although the Sorgenfrey line is paracompact and hence countably paracompact, its countable power contains the [Sorgenfrey plane](../sorgenfrey-plane/index.md) as a closed retract and therefore fails to be countably paracompact.

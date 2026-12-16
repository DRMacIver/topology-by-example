---
name: Closed extension of the rational numbers
construction:
  operator: closed-extension
  args: [rationals]
lean:
  type: "TopologyByExample.ClosedExtension ℚ"
  module: TopologyByExample.Operators.ConsolidatedPart01
forms:
  subject: the closed extension of the rational numbers
---
## Definition

The space is the [closed extension](../../operators/closed-extension.md) $\mathbb{Q}^+$ of the [rational numbers](../rationals/index.md): the set $\mathbb{Q} \cup \{p\}$ whose nonempty open sets are $U \cup \{p\}$ with $U$ open in $\mathbb{Q}$.

## Description

The rational numbers are meagre (not of second category), whereas $\mathbb{Q}^+$ is [of second category](../../theorems/closed-extension-baire.md) because $\{p\}$ is a nonempty open set.

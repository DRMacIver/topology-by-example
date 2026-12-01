---
name: Punctured open interval
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [real-line, real-line]
lean:
  type: ℝ ⊕ ℝ
  module: TopologyByExample.Spaces.PuncturedInterval
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
forms:
  subject: the punctured open interval
---
## Definition

The **punctured open interval** is
$$(0,\tfrac12)\cup(\tfrac12,1)\subseteq\mathbb R$$
with its subspace topology. It is
[homeomorphic to the disjoint sum of two real lines](results/two-real-lines.md).

---
name: Sum of two closed intervals
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [unit-interval, unit-interval]
lean:
  type: unitInterval ⊕ unitInterval
  module: TopologyByExample.Spaces.FiniteRealIntervalSums
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
forms:
  subject: the sum of two closed intervals
---
## Definition

The space is the topological sum $[0,1]\sqcup[0,1]$. The real subspace
$[2,4]\cup[5,6]$ is [homeomorphic to it](results/closure-interior.md).

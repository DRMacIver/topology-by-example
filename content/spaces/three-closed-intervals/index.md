---
name: Sum of three closed intervals
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [two-closed-intervals, unit-interval]
lean:
  type: (unitInterval ⊕ unitInterval) ⊕ unitInterval
  module: TopologyByExample.Spaces.FiniteRealIntervalSums
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
forms:
  subject: the sum of three closed intervals
---
## Definition

The space is the topological sum $[0,1]\sqcup[0,1]\sqcup[0,1]$. The real subspace
$[2,4]\cup[5,6]\cup[7,8]$ is [homeomorphic to it](results/closure-interior-closure.md).

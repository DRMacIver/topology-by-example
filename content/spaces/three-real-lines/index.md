---
name: Sum of three real lines
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [punctured-open-interval, real-line]
lean:
  type: (ℝ ⊕ ℝ) ⊕ ℝ
  module: TopologyByExample.Spaces.FiniteRealIntervalSums
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
forms:
  subject: the sum of three real lines
---
## Definition

The space is the topological sum $\mathbb R\sqcup\mathbb R\sqcup\mathbb R$. The real subspace
$(2,3)\cup(3,4)\cup(5,6)$ is [homeomorphic to it](results/interior.md).

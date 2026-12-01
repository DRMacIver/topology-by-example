---
name: Sum of four real lines
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [punctured-open-interval, punctured-open-interval]
lean:
  type: (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
  module: TopologyByExample.Spaces.RealRaySums
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
forms:
  subject: the sum of four real lines
---
## Definition

The space is the topological sum of four copies of $\mathbb R$.
The real subspace $(-\infty,2)\cup(4,5)\cup(6,7)\cup(8,\infty)$ is
[homeomorphic to it](results/complement-closed-interior-closure.md).

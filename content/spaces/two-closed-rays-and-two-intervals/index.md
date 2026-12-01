---
name: Two closed rays and two closed intervals
cross_ids:
  steen-seebach:
  - 32
forms:
  subject: the sum of two closed rays and two closed intervals
construction:
  operator: sum
  args:
  - two-closed-rays-and-interval
  - unit-interval
lean:
  type: TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval
  module: TopologyByExample.Spaces.ClosedRealRayProperties
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
---
## Definition

The space is the topological sum of two copies of $[0,\infty)$ and two copies of $[0,1]$. Each interval has its usual real subspace topology.
The real subset
$$(-\infty,2]\cup[4,5]\cup[6,7]\cup[8,\infty)$$
is [homeomorphic to this sum](results/real-subset.md).

---
name: Two closed rays, a closed interval and an isolated point
cross_ids:
  steen-seebach:
  - 32
forms:
  subject: the sum of two closed rays and a closed interval and an isolated point
construction:
  operator: sum
  args:
  - two-closed-rays-and-interval
  - one-point-space
lean:
  type: TopologyByExample.ClosedRealRaySums.Space ⊕ Unit
  module: TopologyByExample.Spaces.ClosedRealRayProperties
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
---
## Definition

The space is the topological sum of two copies of $[0,\infty)$, one copy of $[0,1]$, and a one-point space. Each interval has its usual real subspace topology.
The real subset
$$(-\infty,2]\cup\{3\}\cup[4,5]\cup[6,\infty)$$
is [homeomorphic to this sum](results/real-subset.md).

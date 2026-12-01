---
name: Two closed rays and a closed interval
cross_ids:
  steen-seebach:
  - 32
forms:
  subject: the sum of two closed rays and a closed interval
construction: base
lean:
  type: TopologyByExample.ClosedRealRaySums.Space
  module: TopologyByExample.Spaces.ClosedRealRayProperties
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ClosedRealRaySums.nonempty_space
---
## Definition

The space is the topological sum $[0,\infty)\sqcup[0,1]\sqcup[0,\infty)$. Each interval has its usual real subspace topology.
The real subset
$$(-\infty,2]\cup[4,5]\cup[6,\infty)$$
is [homeomorphic to this sum](results/real-subset.md).

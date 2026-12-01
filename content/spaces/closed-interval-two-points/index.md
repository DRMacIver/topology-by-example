---
name: Closed interval with two isolated points
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [unit-interval, finite-discrete]
lean:
  type: TopologyByExample.IntervalTwoPoints.Space
  module: TopologyByExample.Spaces.IntervalTwoPoints
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 8, p. 61'}
forms:
  subject: the closed interval with two isolated points
---
## Definition

The space is the topological sum $[0,1]\sqcup\{p,q\}$, with $p$ and $q$
isolated. Both real subspaces
$$A=\{0\}\cup[1,2]\cup\{3\},\qquad B=[0,1]\cup\{2,3\}$$
are [homeomorphic to this space](results/two-arrangements.md).

---
name: Reciprocal sequence with a closed interval
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [discrete-naturals, unit-interval]
lean:
  type: ℕ ⊕ unitInterval
  module: TopologyByExample.Theorems.ReciprocalSubsets
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
forms:
  subject: the reciprocal sequence with a closed interval
---
## Definition

The space is the real subspace
$$\{1/n:n\geq1\}\cup[2,3].$$
It is [homeomorphic to the sum of a countably infinite discrete space and a
closed interval](results/separated-sum.md).

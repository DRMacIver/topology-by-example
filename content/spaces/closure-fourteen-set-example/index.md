---
name: Closure of the fourteen-set example
cross_ids:
  steen-seebach:
  - 32
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ClosureComplementSubsets.nonempty_closure
lean:
  type: TopologyByExample.ClosureComplementSubsets.ClosureSpace
  module: TopologyByExample.Spaces.ClosureComplementClosure
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
forms:
  subject: the closure of the fourteen-set example
---
## Definition

The space is the closure in $\mathbb R$ of the subset $A$ giving
[fourteen closure–complement sets](../../theorems/fourteen-closure-complement-sets.md),
with its real subspace topology. Explicitly, its points form
$$\{0\}\cup\{1/n:n\geq1\}\cup[2,4]\cup\{9/2\}\cup[5,6]\cup[7,8].$$

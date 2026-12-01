---
name: The original fourteen-set example
cross_ids:
  steen-seebach:
  - 32
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ClosureComplementSubsets.nonempty_original
lean:
  type: TopologyByExample.ClosureComplementSubsets.OriginalSpace
  module: TopologyByExample.Spaces.ClosureComplementOriginal
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
forms:
  subject: the original fourteen-set example
---
## Definition

The space is the real subset
$$A=\{1/n:n\geq1\}\cup(2,3)\cup(3,4)\cup\{9/2\}\cup[5,6]
\cup\bigl(\mathbb Q\cap[7,8)\bigr)$$
with the topology inherited from $\mathbb R$.
Its iterated closures and complements give [exactly fourteen distinct subsets](../../theorems/fourteen-closure-complement-sets.md).

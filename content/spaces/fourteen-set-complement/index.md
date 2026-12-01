---
name: Complement of the fourteen-set example
cross_ids:
  steen-seebach:
  - 32
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ClosureComplementSubsets.nonempty_complement
lean:
  type: TopologyByExample.ClosureComplementSubsets.ComplementSpace
  module: TopologyByExample.Spaces.ClosureComplementComplement
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
forms:
  subject: the complement of the fourteen-set example
---
## Definition

The space is $\mathbb R\setminus A$, with its real subspace topology, where
$$A=\{1/n:n\geq1\}\cup(2,3)\cup(3,4)\cup\{9/2\}\cup[5,6]
\cup\bigl(\mathbb Q\cap[7,8)\bigr).$$
It is one of the [fourteen closure–complement subsets](../../theorems/fourteen-closure-complement-sets.md) obtained from $A$.

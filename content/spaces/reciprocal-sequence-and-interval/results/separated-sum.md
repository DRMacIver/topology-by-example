---
name: The reciprocal sequence and distant interval form a topological sum
status: lean
lean: TopologyByExample.ReciprocalSubsets.intervalUnionHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
---
## Statement

The subspace $\{1/n:n\geq1\}\cup[2,3]$ of $\mathbb R$ is homeomorphic
to $\mathbb N\sqcup[0,1]$, with $\mathbb N$ discrete.

## Proof

The [reciprocal sequence is homeomorphic to the discrete natural
numbers](../../../theorems/reciprocal-sequence-discrete.md). Its points are
at most $1$, whereas every point of $[2,3]$ is at least $2$. Cutting at
$3/2$ therefore separates these two subsets into open and closed summands.
Translation identifies $[2,3]$ with $[0,1]$, giving the stated sum.
$\blacksquare$

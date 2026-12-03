---
name: The reciprocal sequence and distant interval form a topological sum
status: lean
lean: TopologyByExample.ReciprocalSubsets.intervalUnionHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
---
## Statement

The subspace $\{1/n : n \ge 1\} \cup [2, 3]$ of $\mathbb{R}$ is homeomorphic to
$\mathbb{N} \sqcup [0, 1]$, where $\mathbb{N}$ carries the discrete topology.

## Proof

The
[reciprocal sequence is homeomorphic to the discrete natural numbers](../../../theorems/reciprocal-sequence-discrete.md).
Every point of $\{1/n : n \ge 1\}$ is at most $1$, whereas every point of
$[2, 3]$ is at least $2$, so intersecting with $(-\infty, 3/2)$ and
$(3/2, \infty)$ separates the two pieces into disjoint clopen summands.
Translation $x \mapsto x - 2$ identifies $[2, 3]$ with $[0, 1]$, yielding the
required homeomorphism onto $\mathbb{N} \sqcup [0, 1]$. $\blacksquare$

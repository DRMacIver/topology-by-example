---
name: 'When the one-point compactification is a W-space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.w-space, arg1.w-space]
  - [~arg1.w-space, ~arg1.locally-relatively-compact, ~arg1.meta-lindelof, result.w-space]
status: lean
lean: TopologyByExample.WSpace.onePoint_meta
lean_proof: >-
  ⟨@TopologyByExample.WSpace.of_onePoint X t,
  @TopologyByExample.WSpace.onePoint_meta X t⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is a [$W$-space](../properties/w-space.md), then $X$ is a $W$-space.
The converse holds if $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

Restricting the neighbourhood strategy to a subspace proves the first
claim. Conversely, the games at ordinary points can be played entirely
in the open subspace $X$.

Refine the cover by open sets with compact closure to a point-countable
open cover $\mathcal V$. Every member still has compact closure.
Fix a list of all members containing each point of $X$. At infinity
on turn $n$, exclude the closures of the first $n$ members on each
earlier reply's list, using an empty list for $\infty$. This excludes
only a finite union of closed compact sets, so the move is legal.

Once a member of $\mathcal V$ contains a reply, it appears on that
reply's list. All sufficiently late moves then exclude it. Thus each
member contains only finitely many replies, and the same holds for
each compact subset of $X$ by a finite subcover. The replies therefore
converge to $\infty$. $\blacksquare$

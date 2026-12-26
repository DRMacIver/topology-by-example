---
name: Single ultrafilter space with singleton selections
construction: base
requires: [tower-number-continuum]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "⟨TopologyByExample.SingleUltrafilter.point _⟩"
lean:
  type: TopologyByExample.UltrafilterSelection.Space required_pos_tower_2d_number_2d_continuum
  module: TopologyByExample.Spaces.UltrafilterSelection
forms:
  subject: the single ultrafilter space with singleton selections
---
## Definition

Assume that [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Choose a [free ultrafilter with singleton selections](../../theorems/tower-number-ultrafilter-selections.md)
$U$ on $\mathbb N$. Thus if $S_n\in U$ for every $n$, there are
$x_n\in S_n$ such that $\{x_n:n\in\mathbb N\}\in U$.

Form the [single ultrafilter space](../single-ultrafilter/index.md)
$\mathbb N\cup\{p\}$ for this $U$. The integers are isolated and an
open set containing $p$ has the form $\{p\}\cup A$ with $A\in U$.

## Description

Choosing single points from sets accumulating at $p$ gives
[countable strong fan tightness](countable-strong-fan-tightness.md).
On the other hand, no sequence of disjoint finite sets of integers
eventually meets every neighbourhood of $p$, so the space fails the
[Reznichenko property](reznichenko.md).

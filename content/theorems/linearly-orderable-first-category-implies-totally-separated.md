---
name: Linearly orderable spaces of the first category are totally separated
kind: implication
hypotheses: [linearly-orderable, ~second-category]
conclusion: totally-separated
status: lean
lean: TopologyByExample.totallySeparatedSpace_of_isMeagre_univ
lean_proof: "by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_isMeagre_univ (not_not.1 h2)"
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space that is meagre in itself (not of the [second category](../properties/second-category.md)) is [totally separated](../properties/totally-separated.md).

## Proof

Let $X$ carry the order topology of a linear order. If some interval $[x, y]$ with $x < y$ were connected, then a nested interval argument inside $[x, y]$, using connectedness in place of completeness, would show that $X$ is not a countable union of nowhere dense sets. So no such interval is connected, and as in the totally disconnected case each pair $x < y$ is separated by a clopen lower set. $\blacksquare$

---
name: Torsion homeomorphism group non-compact-open space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨by constructor!⟩"}
lean:
  type: TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point
  module: TopologyByExample.Spaces.SparseTwin025
forms:
  subject: the torsion homeomorphism group non-compact-open space
---
## Definition

A countable space consisting of an apex, a chain of marker points indexed by $\mathbb{N}$ whose open neighbourhoods are the tails above them, and for each $j \in \mathbb{N}$ a triple of isolated leaves whose first leaf converges to the apex along $j$ and whose second leaf converges along the first coordinate of the pairing index of $j$.

## Description

Specialization forces every homeomorphism to fix the apex and every marker point, so homeomorphisms only permute each leaf triple and therefore have order dividing $6$. Along paired indices $(n, k)$ with $k \to \infty$ then $n \to \infty$, the transpositions swapping the first two leaves and the last two leaves each converge to the identity in the compact-open topology, while their compositions do not, so composition fails to be continuous.

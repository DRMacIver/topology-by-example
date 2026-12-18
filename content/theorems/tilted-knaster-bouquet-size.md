---
name: Size of a tilted Knaster–Kuratowski bouquet
kind: transfer
operator: tilted-knaster-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.TiltedKnasterBouquet.card
lean_proof: "⟨fun h ↦ (TopologyByExample.TiltedKnasterBouquet.card.trans (max_eq_right h)), fun h ↦ by rw [TopologyByExample.TiltedKnasterBouquet.card]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.TiltedKnasterBouquet.card] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.TiltedKnasterBouquet.card] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

The [tilted Knaster–Kuratowski bouquet](../operators/tilted-knaster-bouquet.md) over a nonempty $X$
has cardinality $\max\{|X|, \mathfrak c\}$.

## Proof

The zero sheet embeds $B_K(X)$ injectively, giving cardinality at least $\max\{|X|, \mathfrak c\}$.
Conversely, every point is determined by its projection to $B_K(X)$ and a rational slope in
$\mathbb{Q} \cap [0, 1]$, giving cardinality at most $\max\{|X|, \mathfrak c\} \cdot \aleph_0 =
\max\{|X|, \mathfrak c\}$. $\blacksquare$

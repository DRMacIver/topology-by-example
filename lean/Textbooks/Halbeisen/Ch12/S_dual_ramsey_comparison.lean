/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.dual_ramsey_comparison: the Dual Ramsey Theorem as a Borel-restricted Generalisation 1

The remark compares the Dual Ramsey Theorem of Carlson and Simpson with the partition form of Ramsey's
theorem (Generalisation 1): the same colouring-and-homogeneity statement about `(ω)^n`, except that the
colourings are restricted to Borel colourings. The item is a comparison, and the only in-scope claim is the
Dual Ramsey Theorem itself, which the book cites without proof. It is therefore stated as the cited
proposition `Halbeisen.Cited.dual_ramsey_theorem`, a `def` of type `Prop` and not a theorem.

The glossary has no notion of a Borel colouring of the finite partitions `(ω)^n`, and the book does not
define one at this point. The Lean `IsBorelColouring` is a local construction: a colouring is Borel when
each colour class is the preimage, under the coding of a partition as the relation "same block", of a
measurable set of relations on `ℕ`. This is a reading choice, flagged for review, and the topology the
book has in mind may differ. A homogeneous set for a colouring is written inline as a set `X` on which
the colour of every `n`-block coarsening is constant.

Not formalized: the informal remark that the theorem is a dual of Ramsey's theorem in a loose sense
(no formal content).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- The relation on `ℕ` coded by a family of sets: two numbers are related when some member of the family
contains both. For a partition this is the relation "lie in a common block". -/
def partitionRelation (Y : Set (Set ℕ)) : ℕ × ℕ → Prop :=
  fun p => ∃ B ∈ Y, p.1 ∈ B ∧ p.2 ∈ B

-- LOCAL DEF
/-- Halbeisen 12.S.dual_ramsey_comparison (local notion). A colouring `π` of the `n`-block partitions of `ω`
with `r` colours is Borel when, for each colour `c`, the set of `n`-block partitions of colour `c` is the
preimage under `partitionRelation` of a measurable set of relations on `ℕ`. The book's phrase "Borel
colourings" is not defined in the glossary; this is a reading choice, see the module docstring. -/
def IsBorelColouring (n r : ℕ) (π : Set (Set ℕ) → Fin r) : Prop :=
  ∀ c : Fin r, ∃ B : Set (ℕ × ℕ → Prop), MeasurableSet B ∧
    ∀ Y ∈ omegaNBlocks n, (π Y = c ↔ partitionRelation Y ∈ B)

/-- Halbeisen 12.S.dual_ramsey_comparison (cited, not proved in the book). The Dual Ramsey Theorem, as the
book's Generalisation 1 restricted to Borel colourings: for every `n` and every Borel colouring of the
`n`-block partitions of `ω` with finitely many colours, there is an infinite partition `X` such that every
`n`-block partition coarser than `X` receives the same colour. -/
def Cited.dual_ramsey_theorem : Prop :=
  ∀ n r : ℕ, ∀ π : Set (Set ℕ) → Fin r, IsBorelColouring n r π →
    ∃ X ∈ omegaInfPartitions, ∃ c : Fin r, ∀ Y ∈ xNBlocks X n, π Y = c

end Halbeisen

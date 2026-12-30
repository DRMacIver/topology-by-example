/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProducts
public import TopologyByExample.Theorems.AlphaPerturbations

/-!
# Which α-gaps survive multiplication?

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Squaring sends either of the two gaps above α₂ to the gap immediately above α₂. -/
theorem square_two_not_one (h : Space .two X) (hn : ¬Space .one X) :
    Space .two (X × X) ∧ ¬Space .half (X × X) :=
  ⟨two_prod h h, fun hp ↦ hn (one_of_half_prod hp (by_contra fun hs ↦ hn (of_no_sequence hs)))⟩

/-- The gap immediately above α₃ survives multiplication by any nonempty α₃ space. -/
theorem prod_three_not_two [Nonempty Y] (h : Space .three X) (hn : ¬Space .two X)
    (hy : Space .three Y) : Space .three (X × Y) ∧ ¬Space .two (X × Y) :=
  ⟨three_prod h hy, fun _ ↦ hn (of_embedding (isEmbedding_prodMkLeft
    (Classical.arbitrary Y)))⟩

/-- The gap immediately above α₄ also survives multiplication by any nonempty α₃ space. -/
theorem prod_four_not_three [Nonempty X] (hx : Space .three X) (h : Space .four Y)
    (hn : ¬Space .three Y) : Space .four (X × Y) ∧ ¬Space .three (X × Y) :=
  ⟨three_four_prod hx h, fun _ ↦ hn (of_embedding (isEmbedding_prodMkRight
    (Classical.arbitrary X)))⟩

/-- Both α₄ factors of a product failing α₄ must lie in the last gap. -/
theorem both_not_three (hx : Space .four X) (hy : Space .four Y)
    (hn : ¬Space .four (X × Y)) : ¬Space .three X ∧ ¬Space .three Y :=
  ⟨fun h ↦ hn (three_four_prod h hy),
    fun h ↦ hn ((space_iff (Homeomorph.prodComm Y X)).mp (three_four_prod h hx))⟩

end TopologyByExample.Alpha

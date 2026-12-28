/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsConstruction

/-!
# A delayed approximation remains admissible

A test before the approximation ordinal sees the same bits if we fix
every row supported below the registration stage and truncate all other
rows at the approximation ordinal. The tests between the two ordinals
already exempt every proposed row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

namespace Construction

variable (C : Construction)

/-- Truncate the proposed rows at an approximation ordinal. At registration
time each proposed row is either unchanged or still too large to have been
an earlier row. -/
theorem admits_trunc {δ a : Ω} (ha : δ < a) {q : ℕ → Ω}
    (hq : ∀ n, C.x (q n) ∈ PowBelow a → C.x (q n) ∈ PowBelow δ) :
    Admits C.cofinal.schedule C.blocks a (fun n ↦ trunc δ (C.x (q n))) := by
  classical
  refine ⟨fun _ ↦ below_mono ha.le (trunc_mem_powBelow _ _), fun b hb T ht ↦ ?_⟩
  by_cases h : δ ≤ b
  · have hp := (previous (a := a) (fun c _ ↦ C.legal c) b hb T ht).2
    apply hp.mono
    rintro y ⟨hy | ⟨n, rfl⟩, hn⟩
    · exact ⟨hy, hn⟩
    exact (hn (below_mono h (trunc_mem_powBelow _ _))).elim
  have hl := lt_of_not_ge h
  let f (y : Cantor) := if y ∈ PowBelow a then y else trunc δ y
  have hm : T.Full (f '' (range C.x \ PowBelow b)) := by
    apply (C.full ht).image
    intro y _ s hs i
    have hi := (((C.legal b).valid T ht).below s hs i).trans hl
    dsimp only [f]
    split
    · rfl
    exact ite_eq_left hi
  apply hm.mono
  rintro y ⟨hy | ⟨n, rfl⟩, hn⟩
  · obtain ⟨c, hc, n, rfl⟩ := mem_iUnion₂.mp hy
    exact ⟨_, ⟨C.toRun.mem _ _, hn⟩, ite_eq_left
      (below_mono hc.2.le ((C.legal c).ok.1 n))⟩
  have he : f (C.x (q n)) = trunc δ (C.x (q n)) := by
    dsimp only [f]
    split
    · exact (trunc_eq_of_mem_powBelow (hq n ‹_›)).symm
    rfl
  refine ⟨_, ⟨mem_range_self (q n), ?_⟩, he⟩
  intro hx
  apply hn
  change trunc δ (C.x (q n)) ∈ PowBelow b
  rwa [trunc_eq_of_mem_powBelow (below_mono hl.le hx)]

end Construction

end TopologyByExample.DelayedRows

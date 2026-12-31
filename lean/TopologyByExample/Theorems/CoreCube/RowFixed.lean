/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowSymmetry

/-!
# Fixed points away from the two attachment sites

For a given homeomorphism the only rows that can move lie above the
projections of the inverse images of the two sites. In particular a
continuous real function taking three distinct values on the marks
guarantees a fixed row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

open CoreBase

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]
  (hoff : ∀ b ∉ A.D, (∀ y, b ⤳ y → b = y) ∨ Rich b)

include hoff

private theorem rich_of_live_base_of_off {b : A.B} (hb : Live (base b : Space A S T)) :
    Rich (base b : Space A S T) := by
  by_cases hd : b ∈ A.D
  · exact site_rich ⟨b, hd⟩
  rcases hoff b hd with h | h
  · obtain ⟨f, h0, hf⟩ := hb
    have hs := (hf 0).1
    rw [h0] at hs
    have he := foot_unique hd (h _ (base_specializes.mp hs)).symm
    exact ((hf 0).2 (h0.trans he.symm)).elim
  · exact rich_map embedding_base h

/-- A row can move only if its root goes into an attachment. -/
theorem row_fixed_of_avoids_attachments (e : Space A S T ≃ₜ Space A S T) (r : A.Index)
    (hp : e (row r (some 0)) ∉ range left)
    (hq : e (row r (some 0)) ∉ range right)
    (i : Option ℕ) : e (row r i) = row r i := by
  have hl := (live_iff e _).mpr (row_live r 0)
  have hn := mt (rich_iff e _).mp (row_not_rich r (some 0))
  cases he : e (row r (some 0)) with
  | base b =>
    rw [he] at hl hn
    exact (hn (rich_of_live_base_of_off hoff hl)).elim
  | row s j =>
    cases j with
    | none =>
      rw [he] at hl
      exact (leaf_not_live s hl).elim
    | some m => exact row_fixed_of_root_image e he i
  | left s => exact (hp ⟨s, he.symm⟩).elim
  | right t => exact (hq ⟨t, he.symm⟩).elim

/-- Outside two specialization cones, every row is fixed pointwise. -/
theorem row_fixed_away (e : Space A S T ≃ₜ Space A S T) (r : A.Index)
    (hp : ¬(foot (e.symm (base A.p.val)) ⤳ r.1.val))
    (hq : ¬(foot (e.symm (base A.q.val)) ⤳ r.1.val))
    (i : Option ℕ) : e (row r i) = row r i := by
  have away {d : A.D} (h : base d.val ⤳ e (row r (some 0))) :
      foot (e.symm (base d.val)) ⤳ r.1.val := by
    have hs := h.map e.symm.continuous
    rw [e.symm_apply_apply] at hs
    exact hs.map continuous_foot
  refine row_fixed_of_avoids_attachments hoff e r ?_ ?_ i
  · rintro ⟨s, hs⟩
    exact hp (away (d := A.p) (by rw [← hs]; exact foot_specializes _))
  · rintro ⟨t, ht⟩
    exact hq (away (d := A.q) (by rw [← ht]; exact foot_specializes _))

/-- If no two points specialize between them to all marks, every
autohomeomorphism has a fixed point, for arbitrary attachments. -/
theorem homeomorphismFixedPointProperty
    (hpair : ∀ b c : A.B, ∃ d : A.D, ¬(b ⤳ d.val) ∧ ¬(c ⤳ d.val)) :
    HomeomorphismFixedPointProperty (Space A S T) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨d, hp, hq⟩ := hpair (foot (e.symm (base A.p.val))) (foot (e.symm (base A.q.val)))
  exact ⟨_, row_fixed_away hoff e (d, 0) hp hq none⟩

end TopologyByExample.CoreCube.Space

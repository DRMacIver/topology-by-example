/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsConditions

/-!
# Encoding the common part of two matrices

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

namespace Condition

variable {T : Template}

/-- All the data needed for gluing, apart from the common rectangle. -/
abbrev Code (R : Set Label) (C : Set Height) :=
  parts (univ : Set (OmegaOne × ℝ)) × parts (R ×ˢ C) × parts (parts C)

theorem code_size {R : Set Label} {C : Set Height} (hr : R.Countable) (hc : C.Countable) :
    #(Code R C) ≤ 𝔠 := by
  have hu : #(univ : Set (OmegaOne × ℝ)) ≤ 𝔠 := by
    simp only [mk_univ, mk_prod, lift_id, mk_real]
    exact (mul_le_mul' omegaOne_le le_rfl).trans_eq (mul_eq_self aleph0_le_continuum)
  have hp := mul_le_mul' (parts_le (countable_le (hr.prod hc)))
    (parts_le (parts_le (countable_le hc)))
  rw [mul_eq_self aleph0_le_continuum] at hp
  simp only [Code, mk_prod, lift_id]
  exact (mul_le_mul' (parts_le hu) hp).trans_eq (mul_eq_self aleph0_le_continuum)

/-- The trace, restricted to old columns. -/
def trace (p : Condition T) (C : Set Height) (d : Label) := {i ∈ C | (d, i) ∈ p.bits}

/-- The signature consisting of the collapse map, rectangle and list of traces. -/
def code (p : Condition T) (R : Set Label) (C : Set Height) : Code R C :=
  (⟨p.collapse, p.hu, subset_univ _⟩,
    ⟨p.bits ∩ (R ×ˢ C), by
      apply (p.hr.prod p.hc).mono
      rintro ⟨d, i⟩ h
      exact ⟨(p.good h.1).1, (p.good h.1).2.1⟩, inter_subset_right⟩,
    ⟨p.trace C '' p.rows, p.hr.image _, by
      rintro _ ⟨d, _, rfl⟩
      exact ⟨p.hc.mono fun _ h ↦ (p.good h.2).2.1, sep_subset _ _⟩⟩)

/-- A cut separating common columns from the remaining ones. -/
def First (p : Condition T) (C : Set Height) :=
  C ⊆ p.cols ∧ ∀ i ∈ C, ∀ j ∈ p.cols, j ∉ C → i < j

theorem cut {p : Condition T} {C : Set Height} (h : p.First C) :
    ∃ a : Height, ∀ i ∈ p.cols, i ∈ C ↔ i < a := by
  by_cases h' : (p.cols \ C).Nonempty
  · obtain ⟨a, ha, hl⟩ := wellFounded_lt.has_min _ h'
    exact ⟨a, fun i hi ↦ ⟨fun hc ↦ h.2 i hc a ha.1 ha.2,
      fun hi' ↦ by_contra fun hn ↦ hl i ⟨hi, hn⟩ hi'⟩⟩
  obtain ⟨a, ha⟩ := height_bound p.hc
  exact ⟨a, fun i hi ↦ ⟨fun _ ↦ ha i hi, fun _ ↦ by_contra fun hn ↦ h' ⟨i, hi, hn⟩⟩⟩

theorem same_trace {p q : Condition T} {R : Set Label} {C : Set Height}
    (h : p.code R C = q.code R C) {d} (hd : d ∈ p.rows) :
    ∃ e ∈ q.rows, ∀ i ∈ C, (d, i) ∈ p.bits ↔ (e, i) ∈ q.bits := by
  have ht : p.trace C '' p.rows = q.trace C '' q.rows :=
    congrArg (fun z ↦ z.2.2.val) h
  obtain ⟨e, he, he'⟩ := (show p.trace C d ∈ q.trace C '' q.rows by
    rw [← ht]; exact mem_image_of_mem _ hd)
  exact ⟨e, he, fun i hi ↦ by
    simpa only [trace, mem_ofPred_eq, hi, true_and] using Set.ext_iff.mp he'.symm i⟩

end Condition

end Matrix

end TopologyByExample.TaggedRows

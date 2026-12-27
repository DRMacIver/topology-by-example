/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPExtent
public import TopologyByExample.Spaces.RankedPStageCovers
public import TopologyByExample.Spaces.RankedPTopology
public import TopologyByExample.Theorems.SparseTwin062

/-!
# The exact Lindelöf degrees and the absence assignment on the full space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

variable (A : Type) [Nonempty A]

theorem countable_degree : topLindelofDegree (Space A .countable) = 𝔠 :=
  le_antisymm (countable_degree_le A) (degree_lb A .countable)

/-- No support can exhaust the coordinates. -/
theorem absent (q : Mode) (x : Space A q) : ∃ a ∈ valids A, a ∉ x.val := by
  apply Set.not_subset.mp
  intro h
  exact (Order.lt_succ 𝔠).not_ge ((height_le_valids A).trans
    ((mk_le_mk_of_subset h).trans (subset_full q x.mem).1))

/-- Each point has an open neighbourhood such that no continuum many of
the chosen neighbourhoods cover the whole space. -/
theorem absence_cover :
    ∃ U : Space A .full → Set (Space A .full),
      (∀ x, x ∈ U x ∧ IsOpen (U x)) ∧
      ∀ D : Set (Space A .full), #D ≤ 𝔠 → ∃ y, ∀ d ∈ D, y ∉ U d := by
  choose a ha hx using absent A .full
  refine ⟨fun x ↦ {y | a x ∉ y.val},
    fun x ↦ ⟨hx x, (test_clopen (a x)).isClosed.isOpen_compl⟩, ?_⟩
  intro D hd
  have hs : a '' D ∈ family A .full := by
    refine ⟨mk_image_le.trans hd, ?_⟩
    rintro _ ⟨d, _, rfl⟩
    exact ha d
  exact ⟨⟨a '' D, hs⟩, fun d hd hm ↦ hm (mem_image_of_mem a hd)⟩

theorem full_degree : topLindelofDegree (Space A .full) = Order.succ 𝔠 := by
  apply le_antisymm (full_degree_le A)
  apply Order.succ_le_iff.mpr
  by_contra! h
  obtain ⟨U, hu, ha⟩ := absence_cover A
  obtain ⟨C, hc, ht⟩ := coverBound_iff.mpr h U (fun x ↦ (hu x).2)
    (fun x ↦ ⟨x, (hu x).1⟩)
  obtain ⟨y, hy⟩ := ha C hc
  obtain ⟨x, hx, hxy⟩ := ht y
  exact hy x hx hxy

theorem not_d_full : ¬VanDouwenDSpace (Space A .full) := by
  intro h
  obtain ⟨U, hu, ha⟩ := absence_cover A
  obtain ⟨D, hc, hd, hcover⟩ := h U hu
  obtain ⟨y, hy⟩ := ha D (space_discrete_le hc hd)
  obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp (show y ∈ ⋃ x ∈ D, U x by rw [hcover]; trivial)
  exact hy x hx hm

end TopologyByExample.RankedP
